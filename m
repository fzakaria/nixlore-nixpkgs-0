From: "HariAmoor-professional" <HariAmoor-professional@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: opencode: Hash mismatch in node_modules derivation
Date: Sat, 20 Sep 2025 04:40:21 +0000
Message-ID: <444527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444527
X-GitHub-Login: HariAmoor-professional
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The `opencode` package (version 0.9.9) fails to build due to a hash mismatch in its `node_modules` fixed-output derivation. The specified hash in the package definition does not match the actual output hash, preventing the package from building.

### Steps to reproduce

1. Run `nix build github:NixOS/nixpkgs/0147c2f1d54b30b5dd6d4a8c8542e8d7edf93b5d#opencode`  
2. Observe the build failure with the following error:  
   ```
   error: hash mismatch in fixed-output derivation '/nix/store/...-opencode-node_modules-0.9.9.drv':
          specified: sha256-sibjZaPzA4r/CjHg0ual5ueEELDUU1jeZjDnZEMrozI=
             got:    sha256-fGf2VldMlxbr9pb3B6zVL+fW1S8bRjefJW+jliTO73A=
   ```

### Expected behaviour

The package should build successfully without hash mismatches.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

- The issue is in the `node_modules` derivation within the `opencode` package, which uses `bun install` to generate the node modules.  
- This suggests that the `bun.lock` file or dependencies in the opencode repository may have changed since the package was last updated, causing the output hash to differ.  
- The package is located at `pkgs/by-name/op/opencode/package.nix` in nixpkgs.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.47, NixOS, 25.11 (Xantusia), 25.11.20250918.0147c2f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/wn3wblni1cm7plb1dvakqcmr31szqdgn-source`

### Notify maintainers

@zestsystem @delafthi

---

**Note for maintainers:**  My suggested fix is as follows:

Update the `outputHash` in the `node_modules` derivation from `sha256-sibjZaPzA4r/CjHg0ual5ueEELDUU1jeZjDnZEMrozI=` to `sha256-fGf2VldMlxbr9pb3B6zVL+fW1S8bRjefJW+jliTO73A=`.  

Alternatively, regenerate the hash by running `nix-prefetch` on the updated source or rebuilding the derivation to capture the correct hash.

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/444527
