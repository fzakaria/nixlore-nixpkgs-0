From: "vacy" <vacy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/snapraid: no snapshot feature option available
Date: Thu, 03 Dec 2026 14:10:25 +0000
Message-ID: <597071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/597071
X-GitHub-Login: vacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- 26.05 - snapraid v15 pulled from unstable

### Describe the bug

snapraid v15 supports syncing from read-only snapshots.
BTRFS needs CAP_SYS_ADMIN to delete subvolumes.

Therefore one can not put "snapshot" config right into .extraConfig option.
mount option on the related volumes "user_subvol_rm_allowed" does not help as snapraid only creates read-only snapshots.

Source: https://www.snapraid.it/manual#sec7-7

### Steps to reproduce

use btrfs and add snapshot to .extraConfig option

### Expected behaviour

.snapshot option available on the nixos module.
that option should then allow CAP_SYS_ADMIN on snapraid-sync


### Additional context

I would like to propose a PR, but I am aware that granting further CAP_ permissions is not done lightly.
Therefore I would like to confirm if that PR would be granted or not.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.7, NixOS, 26.05 (Yarara), 26.05.20261201.8c5f4a7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/dak5dcj59xryf5m6009fmhyq0abl0ri1-source`


### Notify maintainers

@makefu 

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/597071
