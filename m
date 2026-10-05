From: "OrganizedInfinity" <OrganizedInfinity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cyrus_sasl + linux-pam: incompatible berkeley db versions
Date: Mon, 05 Oct 2026 15:30:24 +0000
Message-ID: <570551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570551
X-GitHub-Login: OrganizedInfinity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When using cyrus_sasl with the "pam" authentication mechanism will always fail due to a dynamic library version conflict with pam's pam_userdb module. Pam uses the "db4" package of berkeley db and cyrus_sasl uses the "db" package (version 5) both linked dynamically. This results in some symbols getting overwritten by the different version of the library when loading the pam_userdb module, as the library versions are incompatible this will always fail unpredictably.

### Steps to reproduce

## 1. configure pam and sasluthd
```nix
# in configuration.nix
# enable cyrus_sasl ( optional if launch it under a debugger, see below )
services.saslauthd = {
  enable = true;
  mechanism = "pam";
};

# configure pam to use pam_userdb for imap (the default service of cyrus_sasl)
security.pam.services.imap = 
let
  rule = {
    control = "sufficient";
    modulePath = "${pkgs.linux-pam}/lib/security/pam_userdb.so";
    settings = {
      db = "/etc/imapusers"; # berk db autoappends .db to database paths so the full path will be /etc/imapusers.db
      crypt = "crypt";
    };
    order = 100;
  };
in
{
  unixAuth = false;
  rules.auth."userdb" = rule;
  rules.account."userdb" = rule;
};
```
## 2. create the database
I've found that creating the database correctly is somewhat tedious as pam_userdb will only accept databases created with the legacy ndbm interface and crypt function so I pregenerated a database for convenience:
```
VERSION=3
format=bytevalue
type=hash
db_pagesize=4096
HEADER=END
 75736572
 2479246a39542431686f54777142666a644d6d6b2e54624b7831546331246c4c764944545a6b3654763150496a72322e4c6d692e3461667178424931525a663867514d704336472e35
DATA=END
```
Pipe it into the db_load command from the db package to extract it into a db file. It contains a single user named _user_ with the password _user_.

## 3. test authentication
I'm using pamtester to test the userdb module on its own and testsasluthd to test it under sasl.
```
$ nix shell nixpkgs#pamtester nixpkgs#cyrus_sasl
```
### The pam module on its own
```
$ pamtester user authenticate imap
Password:
pamtester: successfully authenticated
```
(pamtester hides the entered password like sudo)
### Under sasl
```
$ testsaslauthd -u user -p user
0: NO "authentication failed"
```
I've attached the logs sasaluthd produces after this to the relevant log output.

## 4. debugging / root cause
This is an analysis of the consequences of the linking issue described above, It is not necessary to reproduce the issue though it may help in resolving it.

### launch sasl under gbd
(with root privileges)
```
# systemctl stop saslauthd
# gdb saslauthd
```
### set relevant breakpoints and run
```
(gdb) b __db_ndbm_open
❌️ Function "__db_ndbm_open" not defined.
Make breakpoint pending on future shared library load? (y or [n]) y
Breakpoint 1 (__db_ndbm_open) pending.
(gdb) r -a pam -d -n 0
Starting program: /nix/store/qj588qxhck70yyx8vjakgb4vrqpsln5d-cyrus-sasl-2.1.28-bin/bin/saslauthd -a pam -d -n 0
...
```
__db_ndbm_open is the earliest berk db function used by pam, in the source code it comes from the macro _dbm_open_ which is wrapped by _db_open_ in the pam source [pam_userdb.c:222](https://github.com/linux-pam/linux-pam/blob/143d47b40b426144451339cd9289f05c6cc45c9e/modules/pam_userdb/pam_userdb.c#L222)

running with -d and -n 0 prevents saslauthd from forking / detaching

### after breaking
```
Breakpoint 1, 0x00007ffff7924a36 in __db_ndbm_open () from /nix/store/vkzbcqvnxj1inwrjymp3gd0bn61kb0wl-db-4.8.30/lib/libdb-4.8.so
(gdb) disassemble
Dump of assembler code for function __db_ndbm_open:
   0x00007ffff7924a30 <+0>:	push   %rbp
   0x00007ffff7924a31 <+1>:	mov    %rsp,%rbp
   0x00007ffff7924a34 <+4>:	push   %r15
=> 0x00007ffff7924a36 <+6>:	mov    %rdi,%r15
   0x00007ffff7924a39 <+9>:	push   %r14
...
   0x00007ffff7924a8e <+94>:	movl   $0x62642e,-0x440(%rbp,%r13,1)
   0x00007ffff7924a9a <+106>:	call   0x7ffff7834e00 <db_create@plt>
...
```
Notice that the function being called here comes from db-4.8.30 and that it calls db_create from the procedure linkage table.
The db_create function is interesting because once I put a breakpoint on it...
```
(gdb) b db_create
Breakpoint 2 at 0x7ffff7911c50 (2 locations)
```
2 locations are found...
after continuing
```
(gdb) c
Continuing.

Breakpoint 2.2, 0x00007ffff7d73050 in db_create () from /nix/store/nsz0fdxbfn2c3g4bkirc36wplq0ghrbn-db-5.3.28/lib/libdb-5.3.so
(gdb)
```
<mark>The root cause of the issue reveals itself as the ___db_ndbm_open_ function from libdb **4.8** has now called  _db_create_ from libdb **5.3**.</mark>

### the consequences
This is as far as you need to get to diagnose the issue as this is obviously unintended but just out of curiosity I decided to continue debugging.

For contexts sake, libdb uses a structure of function pointers which is returned by db_create and most subsequent interactions with the library happen using these pointers.

With that out of the way: the db_create function returns successfully
```
(gdb) fin
Run till exit from #0  0x00007ffff7d73050 in db_create () from /nix/store/nsz0fdxbfn2c3g4bkirc36wplq0ghrbn-db-5.3.28/lib/libdb-5.3.so
0x00007ffff7924a9f in __db_ndbm_open () from /nix/store/vkzbcqvnxj1inwrjymp3gd0bn61kb0wl-db-4.8.30/lib/libdb-4.8.so
(gdb) p $rax
$1 = 0
```
A part of the __db_ndbm_open function continues normally until this part of the source code (available for download from oracles website):
```c
if ((ret = dbp->set_pagesize(dbp, 4096)) != 0 ||
      (ret = dbp->set_h_ffactor(dbp, 40)) != 0 ||
      (ret = dbp->set_h_nelem(dbp, 1)) != 0 ||
      (ret = dbp->open(dbp, NULL,
      path, NULL, DB_HASH, __db_openflags(oflags), mode)) != 0) {
          __os_set_errno(ret);
          return (NULL);
}
```
Where the mentioned function pointer structure (dbp) is used to call _set_pagesize_

In the debugger:
```
...
   0x00007ffff7924a9a <+106>:	call   0x7ffff7834e00 <db_create@plt>
   0x00007ffff7924a9f <+111>:	test   %eax,%eax
   0x00007ffff7924aa1 <+113>:	jne    0x7ffff7924bc0 <__db_ndbm_open+400>
   0x00007ffff7924aa7 <+119>:	mov    %r14d,%eax
   0x00007ffff7924aaa <+122>:	mov    $0x1000,%esi
   0x00007ffff7924aaf <+127>:	and    $0xfffffffe,%eax
   0x00007ffff7924ab2 <+130>:	or     $0x2,%eax
   0x00007ffff7924ab5 <+133>:	test   $0x1,%r14b
   0x00007ffff7924ab9 <+137>:	cmovne %eax,%r14d
   0x00007ffff7924abd <+141>:	mov    -0x450(%rbp),%rax
   0x00007ffff7924ac4 <+148>:	mov    %rax,%rdi
=> 0x00007ffff7924ac7 <+151>:	call   *0x498(%rax)
   0x00007ffff7924acd <+157>:	test   %eax,%eax
   0x00007ffff7924acf <+159>:	jne    0x7ffff7924bc0 <__db_ndbm_open+400>
...
(gdb) stepi
0x00007ffff7cb1000 in __ham_set_h_ffactor () from /nix/store/nsz0fdxbfn2c3g4bkirc36wplq0ghrbn-db-5.3.28/lib/libdb-5.3.so
```
And now instead of calling _set_pagesize_ like intended it ends up calling ___ham_set_h_ffactor_ because the DB structures have different layouts across the two versions.

This function happens to return 0 and so does the next, so we continue:
```
(gdb) p $rax
$2 = 93824992338880
(gdb) fin
Run till exit from #0  0x00007ffff7cb1000 in __ham_set_h_ffactor () from /nix/store/nsz0fdxbfn2c3g4bkirc36wplq0ghrbn-db-5.3.28/lib/libdb-5.3.so
0x00007ffff7924acd in __db_ndbm_open () from /nix/store/vkzbcqvnxj1inwrjymp3gd0bn61kb0wl-db-4.8.30/lib/libdb-4.8.so
(gdb) p $rax
$3 = 0
...
(gdb) stepi
0x00007ffff7d71d40 in __db_set_errcall () from /nix/store/nsz0fdxbfn2c3g4bkirc36wplq0ghrbn-db-5.3.28/lib/libdb-5.3.so
...
(gdb) p $rax
$5 = 0
```
The next function has a more interesting result:
```
(gdb) stepi
0x00007ffff7d71d20 in __db_set_errpfx () from /nix/store/nsz0fdxbfn2c3g4bkirc36wplq0ghrbn-db-5.3.28/lib/libdb-5.3.so
(gdb) fin
Run till exit from #0  0x00007ffff7d71d20 in __db_set_errpfx () from /nix/store/nsz0fdxbfn2c3g4bkirc36wplq0ghrbn-db-5.3.28/lib/libdb-5.3.so
0x00007ffff7924b07 in __db_ndbm_open () from /nix/store/vkzbcqvnxj1inwrjymp3gd0bn61kb0wl-db-4.8.30/lib/libdb-4.8.so
(gdb) p $rax
$6 = 93824992338880
```
The result is a seemingly random value.

Looking at this functions signature:
```c
static void __db_set_errpfx __P((DB *, const char *));
```
It has a return type of void, meaning it likely did not modify rax at all.

Looking back at the assembly:
```
   0x00007ffff7924afe <+206>:	mov    %rax,%rdi
   0x00007ffff7924b01 <+209>:	call   *0x478(%rax)
```
RAX is assigned to the DB pointer to call the function, so a heap pointer is being interpreted as return code.

___db_ndbm_open_ then sets errno to this misinterpreted pointer and returns unsuccessfully, which is interpreted by pam_userdb as a failure while opening the database, producing the PAM auth error seen in the logs.

### Expected behaviour

saslauthd should be able to authenticate users with the pam_userdb module, see the third reproduction step

### Screenshots

_No response_

### Relevant log output
```console
saslauthd[52558] :num_procs  : 5
saslauthd[52558] :mech_option: NULL
saslauthd[52558] :run_path   : /run/saslauthd
saslauthd[52558] :auth_mech  : pam
saslauthd[52558] :using accept lock file: /run/saslauthd/mux.accept
saslauthd[52558] :master pid is: 0
saslauthd[52558] :listening on socket: /run/saslauthd/mux
saslauthd[52558] :using process model
saslauthd[52558] :forked child: 52559
saslauthd[52559] :acquired accept lock
saslauthd[52558] :forked child: 52560
saslauthd[52558] :forked child: 52561
saslauthd[52558] :forked child: 52562
saslauthd[52559] :released accept lock
saslauthd[52560] :acquired accept lock
saslauthd[52559] :auth failure: [user=user] [service=imap] [realm=] [mech=pam] [reason=PAM auth error]
```
### Additional context

I'm fully aware of the causes of this issue and how to potentially resolve it, I'm just putting it out there in case somebody smarter than me figures out a better solution than upgrading/downgrading a library or linking it statically ;)

Also this is my first issue in nixpkgs, please feel free to correct me on anything here.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.2, NixOS, 26.11 (Zokor), 26.11.20260902.3ed67ec`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/c4ymw711a6r51sgvazgk9kvy1r6cxqhy-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/570551
