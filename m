From: "NeuerUser" <NeuerUser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: incus: apparmor profile too restrictive
Date: Thu, 26 Feb 2026 09:44:16 +0000
Message-ID: <494310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494310
X-GitHub-Login: NeuerUser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

On a system with incus and apparmor enabled, the following operations fail:

````
Feb 26 10:02:39 incus3 audit[6848]: AVC apparmor="STATUS" operation="profile_load" profile="incusd" name="incus_archive-b665995d-7975-42db-a35f-a52061fd8dca" pid=6848 comm="apparmor_parser"
Feb 26 10:02:39 incus3 audit[6849]: AVC apparmor="DENIED" operation="open" class="file" profile="incus_archive-b665995d-7975-42db-a35f-a52061fd8dca" name="/dev/tty" pid=6849 comm="gzip" requested_mask="wr" denied_mask="wr" fsuid=0 ouid=0
Feb 26 10:02:39 incus3 audit[6849]: AVC apparmor="DENIED" operation="exec" class="file" profile="incus_archive-b665995d-7975-42db-a35f-a52061fd8dca" name="/nix/store/0hq8fc3ihp7clficpl72lxybfb23qvfc-gzip-1.14/bin/.gzip-wrapped" pid=6849 comm="gzip" requested_mask="x" denied_mask="x" fsuid=0 ouid=0
Feb 26 10:02:39 incus3 audit[6849]: AVC apparmor="DENIED" operation="open" class="file" profile="incus_archive-b665995d-7975-42db-a35f-a52061fd8dca" name="/nix/store/0hq8fc3ihp7clficpl72lxybfb23qvfc-gzip-1.14/bin/.gzip-wrapped" pid=6849 comm="gzip" requested_mask="r" denied_mask="r" fsuid=0 ouid=0
````

The error happens, when "Incus import" or "incus image import" is used. Not sure, if this can be easily added to the apparmor profile...

### Steps to reproduce

1. setup a system with 
```
virtualisation.incus = {
      enable = true;
      ui.enable = true; };
security.apparmor.enable = true;
```
2. create a vm in the ui and export it
3. reimport the vm
4. the creation never stops and journalctl shows the apparmor error

### Expected behaviour

the gzip operation should be allowed

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.12.68, NixOS, 25.11 (Xantusia), 25.11.20260203.e576e3c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/kgp2lkqawayipws2p64flyp06sgzzf0r-source`


### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/494310
