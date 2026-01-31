From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-facter-modules: NVIDIA driver incorrectly added to initrd modules, causing build failure
Date: Sat, 31 Jan 2026 08:46:52 +0000
Message-ID: <485579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485579
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

1. Use nixos-facter-modules (integrated into Nixpkgs) on a system with an NVIDIA GPU.
2. Generate a facter.json that includes "driver": "nvidia".
3. Import the facter data into your NixOS configuration.
4. Attempt to build the system: nixos-rebuild build.
5. The build fails during the initrd generation phase because it attempts to include the nvidia kernel module from the base kernel tree.

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
root module: nvidia
modprobe: FATAL: Module nvidia not found in directory /nix/store/22mcb1jnd5y00x6iswvrc7l3y5d8qa88-linux-6.18.4-modules/lib/modules/6.18.4
```

### Additional context

Opened an [issue](https://github.com/nix-community/nixos-facter/issues/385) on the facter side already; [brianmcgee](https://github.com/brianmcgee) suggested to open an issue on nixpkgs.

My [facter.json](https://github.com/user-attachments/files/24979521/facter.json).

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.4, NixOS, 26.05 (Yarara), 26.05.20260111.ffbc9f8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - nixpkgs: `/nix/store/ln4j1iqnnzs2ynx2cr88bdh65fmds2aq-source`
```
The same build failure occurs on lts kernel. 

### Notify maintainers

@yorickvP 
@brianmcgee 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/485579
