From: "maximizeIT" <maximizeIT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: opencode
Date: Tue, 03 Nov 2026 12:50:11 +0000
Message-ID: <582673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/582673
X-GitHub-Login: maximizeIT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

1. `nix build github:NixOS/nixpkgs/f9887a8a434bfba06e20dfc77bc8e0628266af84#opencode` (current `nixpkgs-unstable`, opencode 2.2.5)
2. The fixed-output derivation `opencode-node_modules-2.2.5` fails with a hash mismatch.

### Can Hydra reproduce this build failure?

I don't know, but there is no cached `opencode-2.2.5` on cache.nixos.org for aarch64-darwin, aarch64-linux or x86_64-linux, while 2.2.1 is cached.

### Link to Hydra build job

_No response_

### Relevant log output

```
error: hash mismatch in fixed-output derivation '/nix/store/binknfnrq9y1fp0sswd0sk8xla77ff4f-opencode-node_modules-2.2.5.drv':
         specified: sha256-xfOVcw1+waLVNhFDwzOtzxrUSQEogvn88YomydOlhwc=
            got:    sha256-dIveiaiPFGSItwLyeMuPDxTE9gpvvnlTCB/+nG24qCc=
error: Cannot build '/nix/store/z4fx228m0vsh1kbj7jf51wlfspbgcjwc-opencode-2.2.5.drv'.
       Reason: 1 dependency failed.
```

### Additional context

The `outputHash` was set in #581607 (opencode 2.2.1 -> 2.2.5, merged 2 Nov 08:51 UTC). Possibly related: `node_modules` is produced by `bun install`, and #577354 (bun 1.4.2 -> 1.4.4) was merged a few hours later (2 Nov 11:34 UTC), so the hash may have been computed with the previous bun. I haven't verified that.

The derivation uses a single hash for all platforms (`bun install --os=*`), so updating `outputHash` to the "got" value above may be enough, but I could only test on aarch64-darwin.

### System metadata

- system: `"aarch64-darwin"`
- host os: `Darwin 27.2.0, macOS 27.2`
- multi-user?: `yes`
- sandbox: `no`
- version: `nix-env (Determinate Nix 3.22.3) 2.35.2`

### Notify maintainers

@delafthi @DuskyElf @graham33 @xiaoxiangmoe

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a duplicate of an existing issue.
- [x] I assert that I have read the NixOS Code of Conduct and agree to abide by it.

### Is this issue important to you?

Add a :+1: reaction to issues you find important.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/582673
