From: "JMarianoIFSTTAR" <JMarianoIFSTTAR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: backintime-qt: /var/cron: Permission denied
Date: Mon, 24 Aug 2026 10:10:48 +0000
Message-ID: <556026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/556026
X-GitHub-Login: JMarianoIFSTTAR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Running backintime-qt leads to :
* (OK) displaying curent and default backup profil (ok)   / already defined by using previous backqintime/d
eb package, I'm using nix-env within Ubuntu 24.04
* (KO) /var/cron: Permission denied
* (KO) ERROR: Failed to write new crontab.

Thus, I suppose that backintime will not run periodically in the future which is a "problem".


### Steps to reproduce

LANG=C backintime-qt 

### Expected behaviour

Running without displaying the previously described  error messages

### Screenshots

_No response_

### Relevant log output

```console
LANG=C backintime-qt

Back In Time
Version: 1.6.1

Back In Time comes with ABSOLUTELY NO WARRANTY.
This is free software, and you are welcome to redistribute it
under certain conditions; type `backintime --license' for details.


qt.core.qobject.connect: QObject::connect: the SLOT() macro is used with a non-slot function: QAbstractItemModel::sort(int,Qt::SortOrder). This currently works due to backwards-compatibility reasons. In Qt7 the SLOT() macro will work only for methods marked as slots.
Error: password store is empty. Try "pass init".
ERROR: Failed to get content via "/nix/store/pgzinb4fjradda142j3i2cy7ygb82gal-cron-4.1/bin/crontab". Return code of ['/nix/store/pgzinb4fjradda142j3i2cy7ygb82gal-cron-4.1/bin/crontab', '-l'] was 1. Stderr: cannot chdir(/var/cron), bailing out.
/var/cron: Permission denied

ERROR: Failed to write crontab lines with "/nix/store/pgzinb4fjradda142j3i2cy7ygb82gal-cron-4.1/bin/crontab". Return code was 1. Error was:
cannot chdir(/var/cron), bailing out.
/var/cron: Permission denied

ERROR: Failed to write new crontab.
```

### Additional context

The "deb" backintime 1.4.3  is ok on this machine (Ubuntu 24.04) without tweaking anything.


### System metadata

```
- system: `"x86_64-linux"`
 - host os: `Linux 6.8.0-1005-oem, Ubuntu, 24.04.4 LTS (Noble Numbat), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35pre20260407_a37db9d2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/3a5hc48nj4czkxz3h9mfpai67k2v8pi3-nixpkgs/nixpkgs`
```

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
GitHub: https://github.com/NixOS/nixpkgs/issues/556026
