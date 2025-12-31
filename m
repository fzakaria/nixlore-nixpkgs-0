From: "alemonmk" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/opensmtpd: procPackages with opensmtpd-filter-dkimsign does not work
Date: Wed, 31 Dec 2025 17:55:36 +0000
Message-ID: <475685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475685
X-GitHub-Login: alemonmk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

```
$ ls /nix/store/35gbw39i2hqmaj9yvzr9v64i8zl440cr-opensmtpd-7.8.0p0/libexec/opensmtpd
encrypt  lockspool  mail.lmtp  mail.local  mail.maildir  mail.mboxfile  mail.mda

$ ls /nix/store/cggpbly99n9ah55sd18s225k4qdn7yh1-opensmtpd-filter-dkimsign-0.6/libexec/opensmtpd
filter-dkimsign

$ ls /nix/store/42fdniabhqa8jswxlmrda75y53c1c7x2-opensmtpd-procs/libexec/smtpd -al
total 8
dr-xr-xr-x 2 root root 4096 Jan  1  1970 .
dr-xr-xr-x 3 root root 4096 Jan  1  1970 ..
```

Probably packaging issue but I typed a lot for this module issue, my apologies.

This is convoluted. Commit 132c73dd296a80fc3e272057ad1e82fd2656609f says `libexec` folder name has changed, [the tables are](https://github.com/OpenSMTPD/table-mysql/blob/57e56d06c15e7729525eded25493cc38f8e3e180/Makefile.am#L14) but OpenSMTPD itself does not, [because it wasn't configured as such](https://github.com/OpenSMTPD/OpenSMTPD/blob/6b362d305179cc9f5dba3eed266e7c757795365f/configure.ac#L58-L95) so things should break everywhere except OpenBSD. ~~Maybe a upstreamable bug? I don't see such issue in their issues.~~ My bet's they would not be bothered.

Side note, [Debian just put the tables back to `libexec/opensmtpd`](https://sources.debian.org/patches/opensmtpd-table-ldap/1.0-1/0001-Make-installation-directory-compatible-with-portable.patch/).

What's more interesting is, source for filter-dkimsign 0.6 is gone (https://imperialat.at/releases/filter-dkimsign-0.6.tar.gz gives you 404). There's absolutely no versioning information in its source code, only a revision number shown [here](https://imperialat.at/dev/filter-dkimsign/). I have no idea if 0.5 release correspond to the current revision, nor what's changed between 0.5, 0.6 and rev 79. I cannot simply make a overlay on current revision as there's no rev 79 tarball available, though 0.5 is probably viable because that's what Debian packaged.

### Steps to reproduce

```nix
  users.users.dkimsign = {
    group = "dkimsign";
    isSystemUser = true;
  };
  users.groups.dkimsign = { };

  services.opensmtpd = {
    enable = true;
    procPackages = [ pkgs.opensmtpd-filter-dkimsign ];
    serverConfiguration =
      let
        dkimsignuser = config.users.users.dkimsign.name;
      in
      ''
        filter dkim-sign proc-exec "filter-dkimsign -tz -a rsa-sha256 -d rmntn.net -s appmsgs -k ${config.sops.secrets.dkimkey.path}" user ${dkimsignuser} group ${dkimsignuser}
        listen on socket filter "dkim-sign"
        listen on lo0 port 25 filter "dkim-sign"
      '';
  };
```

### Expected behaviour

filter-dkimsign should be available to opensmtpd.

### Screenshots

_No response_

### Relevant log output

```console
smtpd[672]: dkim-sign: sh: line 1: /nix/store/35gbw39i2hqmaj9yvzr9v64i8zl440cr-opensmtpd-7.8.0p0/libexec/opensmtpd/filter-dkimsign: No such file or directory
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 25.11 (Xantusia), 25.11.20251228.9ef2612`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/xhgq6c23wj99i1yb77vjb12i95dkbf30-source`

### Notify maintainers

@obadz @ekleog @vifino for opensmtpd
@malte-v for opensmtpd-filter-dkimsign
@pks-t @wolfgangwalther for commit 132c73dd296a80fc3e272057ad1e82fd2656609f

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/475685
