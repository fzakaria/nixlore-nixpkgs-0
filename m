From: "spotdemo4" <spotdemo4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsStatic.rsync
Date: Wed, 01 Jul 2026 13:50:10 +0000
Message-ID: <537437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537437
X-GitHub-Login: spotdemo4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

nix build nixpkgs#pkgsStatic.rsync

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
----- itemize log follows
Testing for symlinks using 'test -h'
        makepath /build/rsync-3.4.4/testtmp/itemize/from/foo
        makepath /build/rsync-3.4.4/testtmp/itemize/from/bar/baz
Running: "/build/rsync-3.4.4/rsync -iplr '/build/rsync-3.4.4/testtmp/itemize/from/' '/build/rsync-3.4.4/testtmp/itemize/to/'
"
created directory /build/rsync-3.4.4/testtmp/itemize/to
cd+++++++++ ./
cd+++++++++ bar/
cd+++++++++ bar/baz/
>f+++++++++ bar/baz/rsync
cd+++++++++ foo/
>f+++++++++ foo/config1
>f+++++++++ foo/config2
>f+++++++++ foo/extra
cL+++++++++ foo/sym -> ../bar/baz/rsync
Running: "/build/rsync-3.4.4/rsync -iplrH '/build/rsync-3.4.4/testtmp/itemize/from/' '/build/rsync-3.4.4/testtmp/itemize/to/
'"
>f..T...... bar/baz/rsync
>f..T...... foo/config1
>f.sTp..... foo/config2
hf..T...... foo/extra => foo/config1
Running: "/build/rsync-3.4.4/rsync -iplrtc '/build/rsync-3.4.4/testtmp/itemize/from/' '/build/rsync-3.4.4/testtmp/itemize/to
/'"
.f..tp..... bar/baz/rsync
.d..t...... foo/
.f..t...... foo/config1
>fcstp..... foo/config2
cLc.t...... foo/sym -> ../bar/baz/rsync
Running: "/build/rsync-3.4.4/rsync -vvplrH '/build/rsync-3.4.4/testtmp/itemize/from/' '/build/rsync-3.4.4/testtmp/itemize/to
/'"
sending incremental file list
delta-transmission disabled for local transfer or --whole-file
bar/baz/rsync is uptodate
foo/config1 is uptodate
foo/extra is uptodate
foo/sym is uptodate
foo/config2
total: matches=0  hash_hits=0  false_alarms=0 data=48283

sent 48,587 bytes  received 242 bytes  97,658.00 bytes/sec
total size is 188,590  speedup is 3.86
Running: "/build/rsync-3.4.4/rsync -ivvplrtH '/build/rsync-3.4.4/testtmp/itemize/from/' '/build/rsync-3.4.4/testtmp/itemize/
to/'"
sending incremental file list
delta-transmission disabled for local transfer or --whole-file
.d          ./
.d          bar/
.d          bar/baz/
.f...p..... bar/baz/rsync
.d          foo/
.f          foo/config1
>f..t...... foo/config2
hf          foo/extra
.L          foo/sym -> ../bar/baz/rsync
total: matches=0  hash_hits=0  false_alarms=0 data=48283

sent 48,587 bytes  received 134 bytes  97,442.00 bytes/sec
total size is 188,590  speedup is 3.87
Running: "/build/rsync-3.4.4/rsync -vplrtH '/build/rsync-3.4.4/testtmp/itemize/from/' '/build/rsync-3.4.4/testtmp/itemize/to/'"
sending incremental file list
foo/config2

sent 48,561 bytes  received 41 bytes  97,204.00 bytes/sec
total size is 188,590  speedup is 3.88
Running: "/build/rsync-3.4.4/rsync -iplrtH '/build/rsync-3.4.4/testtmp/itemize/from/' '/build/rsync-3.4.4/testtmp/itemize/to/'"
.f...p..... foo/config1
>f..t...... foo/config2
Running: "/build/rsync-3.4.4/rsync -ivvplrtH --copy-dest=../to '/build/rsync-3.4.4/testtmp/itemize/from/' '/build/rsync-3.4.4/testtmp/itemize/to2/'"
sending incremental file list
created directory /build/rsync-3.4.4/testtmp/itemize/to2
delta-transmission disabled for local transfer or --whole-file
cd          ./
cd          bar/
cd          bar/baz/
cf          bar/baz/rsync
cd          foo/
cf          foo/config1
cf          foo/config2
hf          foo/extra => foo/config1
cL          foo/sym -> ../bar/baz/rsync
total: matches=0  hash_hits=0  false_alarms=0 data=0

sent 267 bytes  received 186 bytes  906.00 bytes/sec
total size is 188,590  speedup is 416.31
--- /build/rsync-3.4.4/testtmp/itemize/rsync.chk        2026-07-01 13:38:58.960954312 +0000
+++ /build/rsync-3.4.4/testtmp/itemize/rsync.out        2026-07-01 13:38:59.009955220 +0000
@@ -6,4 +6,4 @@
 cf          foo/config1
 cf          foo/config2
 hf          foo/extra => foo/config1
-cLc.t...... foo/sym -> ../bar/baz/rsync
+cL          foo/sym -> ../bar/baz/rsync
Failed: output differs
----- itemize log ends
FAIL    itemize
PASS    longdir
PASS    merge
PASS    missing
PASS    mkpath
PASS    open-noatime
SKIP    protected-regular (Can't chown (need root or unshare with uidmap))
PASS    proxy-response-line-too-long
PASS    relative
PASS    safe-links
PASS    secure-relpath-validation
PASS    sender-flist-symlink-leak
SKIP    simd-checksum (simdtest not built (SIMD not available))
PASS    ssh-basic
PASS    symlink-dirlink-basis
PASS    symlink-ignore
PASS    trimslash
PASS    unsafe-byname
PASS    unsafe-links
PASS    wildmatch
SKIP    xattrs-hlink (Unable to set an xattr)
SKIP    xattrs (Unable to set an xattr)
------------------------------------------------------------
----- overall results:
      43 passed
      1 failed
      15 skipped
------------------------------------------------------------
overall result is 1
make: *** [Makefile:337: check] Error 1
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.36, NixOS, 26.11 (Zokor), 26.11.20260626.e73de5b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.21.1) 2.34.7`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/kfs4nfy1705ksbn0gv15ls921cc90h2z-source`

### Notify maintainers

@balsoft @infinisil @andir @leona-ya @pyrox0

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/537437
