From: "merrkry" <merrkry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: t3code: app-name mismatch breaks access to existing encrypted data
Date: Sun, 18 Oct 2026 17:22:34 +0000
Message-ID: <575671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575671
X-GitHub-Login: merrkry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

The nixpkgs `t3code` build [copies the source `package.json` and launches its directory with Electron](https://github.com/NixOS/nixpkgs/blob/548097397d8ad3e62a4080e9ef9a0ee143e742ef/pkgs/by-name/t3/t3code/unwrapped.nix#L141-L169), preserving top-level `productName`: historically `T3 Code (Alpha)`, now `T3 Code (Beta)` [in 0.1.0](https://github.com/pingdotgg/t3code/blob/81493efb71e8e8244f95d3e9f71d8369654ab151/apps/desktop/package.json#L45).

The [official release script](https://github.com/pingdotgg/t3code/blob/81493efb71e8e8244f95d3e9f71d8369654ab151/scripts/build-desktop-artifact.ts#L3862-L3901) instead writes `name: "t3code"` without a top-level `productName`, keeping the name stable.

Electron [prefers `productName`, then `name`](https://github.com/electron/electron/blob/774d5d0a051374923758372a4ee4bf04f473151d/default_app/main.ts#L123-L129), and [captures the application name in Linux's encryption configuration](https://github.com/electron/electron/blob/774d5d0a051374923758372a4ee4bf04f473151d/shell/browser/electron_browser_main_parts.cc#L649-L689).

This could lead to different safeStorage/keyring identities and decryption failure after upgrading to 0.1.0, or when switching between nixpkgs packaging and official binaries.

Related upstream issue: [pingdotgg/t3code#20906](https://github.com/pingdotgg/t3code/issues/20906).

Given that we already shipped 0.1.0, users would need a manual migration anyways. I suggest we patch it to `t3code`.

### Steps to reproduce

1. Using disposable data and a test keyring on Linux, save safeStorage-encrypted data with the Alpha source build.
2. Upgrade to the 0.1.0 source build, or switch to an official binary, keeping the same data and keyring.
3. Attempt to read the existing encrypted data.

### Expected behaviour

Existing encrypted data remains readable after upgrades or switching packages.

### Additional context

Investigated and drafted with Codex (GPT-6.1). Rewritten by human for reading less painfully.

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.18.55, NixOS, 26.11 (Zokor), 26.11.20261015.6bacccf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.23.2) 2.35.3`
 - nixpkgs: `/nix/store/5j3f0cml21hkng9qs8nxphskd2df1pbp-source`

### Notify maintainers

@iamanaws @qweered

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
GitHub: https://github.com/NixOS/nixpkgs/issues/575671
