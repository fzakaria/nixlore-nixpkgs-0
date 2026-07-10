From: "philpax" <philpax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bs-manager: pinned depotdownloader is out of date
Date: Fri, 10 Jul 2026 23:12:49 +0000
Message-ID: <540540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540540
X-GitHub-Login: philpax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

nixpkgs's distribution of BSManager replaces BSManager's own vendored DepotDownloader (a fork of ~3.4.0) with [a Nix-compatible build](https://github.com/NixOS/nixpkgs/blob/720496acdd085f25e0272b636260e3d9c556257f/pkgs/by-name/bs/bs-manager/depotdownloader/default.nix).

Unfortunately, this build (~2.7.4) dates to December 2024; since then, Steam has rolled out zstd-compressed updates, which 2.7.4 cannot handle. As a result, any new versions of Beat Saber fail to install (see excerpt of errors below).

### Steps to reproduce

1. Attempt to install Beat Saber v1.44.1 with the BSManager in nixpkgs.
2. The download will fail to progress past 2%, with the logs consisting of repeated End of Central Directory errors.

### Expected behaviour

Installing Beat Saber v1.44.1 completes without issue.

### Screenshots

_No response_

### Relevant log output

```console
[2026-07-11 00:18:02.592] [info]  DepotDownloader stdout: Encountered unexpected error downloading chunk 8f0e6548f68b2427d5404286d978e4cd771e9347: End of Central Directory record could not be found.
 
[2026-07-11 00:18:02.593] [info]  DepotDownloader stdout: Encountered unexpected error downloading chunk 509f6b278fd79a1fe8e68447c06fc9fccc1522de: End of Central Directory record could not be found.
```

### Additional context

I [vibe-coded a local overlay](https://github.com/philpax/nixos-configuration/commit/90a8cbf20d2667c9a1a46fa9d52ec548e0fc0d75) that patches the DepotDownloader build to match the one in BSManager proper. I can confirm that this fixes the issue, and that I can successfully download 1.44.1.

I presume that the fix would take this shape, but I thought it imprudent to submit a vibed PR 😅

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.1, NixOS, 26.05 (Yarara), 26.05.4364.0ad6f47ea4fe`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/lvbbslx6yizwvp0ny1sjymh4c4z8mwy0-nixos-26.05/nixos`

### Notify maintainers

@Mistyttm @Scrumplex @ImSapphire @TomaSajt 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/540540
