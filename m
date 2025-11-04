From: "cohei" <cohei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccusage: init at 18.0.11
Date: Tue, 04 Nov 2025 14:34:11 +0000
Message-ID: <453892.c3486308183@nixpkgs.nixlore.dev>
In-Reply-To: <453892@nixpkgs.nixlore.dev>
References: <453892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453892#issuecomment-3486308183
X-GitHub-Login: cohei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encountered two issues when testing this package:

## Issue 1: Platform-specific hash mismatch

When testing the build on aarch64-linux (using Docker container):

```
error: hash mismatch in fixed-output derivation '/nix/store/...-ccusage-pnpm-deps.drv':
         specified: sha256-12F/FZrsmQAwghqgp7mZf319Zfx8MV/W34RcBBP3kT0=
            got:    sha256-wPhFCJpOWdq/wOwBZy0IovnR7LXjc91937gUAaCCTpI=
```

The `pnpmDeps` hash differs between platforms:
- **aarch64-darwin**: `sha256-12F/FZrsmQAwghqgp7mZf319Zfx8MV/W34RcBBP3kT0=`
- **aarch64-linux**: `sha256-wPhFCJpOWdq/wOwBZy0IovnR7LXjc91937gUAaCCTpI=`

This is because ccusage has platform-specific dependencies (esbuild, rollup, sharp, workerd, etc.) in its pnpm-lock.yaml, which results in different dependency trees per platform.

This issue was also mentioned in [PR #418299](https://github.com/NixOS/nixpkgs/pull/418299#pullrequestreview-3000494392), where it was suggested to follow the approach used in the helix-gpt package (maintaining per-system hashes). However, I'm not familiar with how to implement this for pnpm packages.

## Issue 2: Build fails with sandbox enabled

The package builds successfully on aarch64-darwin with the default sandbox setting (false), but fails when `sandbox = true`:

```
 ERR_PNPM_RECURSIVE_RUN_FIRST_FAIL  ccusage@17.1.3 build: `tsdown`
Exit status 1
```

This is the same failure seen in @jasonxue1's [nixpkgs-review results](https://github.com/NixOS/nixpkgs/pull/453892#issuecomment-3442584795) for all platforms. I'm not yet sure what's causing this sandbox-specific failure.

I'd be glad for any help with these issues!
