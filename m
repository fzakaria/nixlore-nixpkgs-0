From: "DuskyElf" <DuskyElf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: opencode
Date: Thu, 12 Nov 2026 18:59:01 +0000
Message-ID: <587196.c6833049396@nixpkgs.nixlore.dev>
In-Reply-To: <587196@nixpkgs.nixlore.dev>
References: <587196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/587196#issuecomment-6833049396
X-GitHub-Login: DuskyElf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't really an opencode bug. `bun install` runs in the fixed-output `node_modules` derivation, which is allowed to use the network. Nix forwards the proxy CA as `NIX_SSL_CERT_FILE` ([#303307](https://github.com/NixOS/nixpkgs/pull/303307)) and makes that bundle available inside the build. But bun reads `SSL_CERT_FILE`, not `NIX_SSL_CERT_FILE`, and stdenv sets `SSL_CERT_FILE=/no-cert-file.crt`. So the bundle Nix handed over is invisible to bun. `cacert`'s setup hook copies one to the other ([d390013](https://github.com/NixOS/nixpkgs/commit/d3900130913dbbc1d36e81ace76f881e3e399137)), and this FOD doesn't pull in `cacert`. The override works because it does that bridge by hand.

Fix:

```nix
nativeBuildInputs = [ bun cacert writableTmpDirAsHomeHook ];
```

The hook keeps your CA when the path is readable, otherwise it falls back to the nixpkgs bundle. The FOD output path doesn't change, so cached `node_modules` stay valid. Against a self-signed local registry, the same derivation fails with `DEPTH_ZERO_SELF_SIGNED_CERT` without `cacert` and installs with it.

Hydra doesn't hit this, it has direct internet. It only shows up on local builds, and #585600 is why 2.2.5+ needs them.

The Nix side is the real gap: the bundle is mounted but never put into the build environment. That's NixOS/nix#10783 and NixOS/nix#12698, with general tracking in #8247 and the darwin reports in #409848 and #200450. Other fetchers hit the same thing, see #443454, #420608, #518315 and #304483. Every `bun install` FOD shares it, so a hook in the `bun` package would fix the rest. stdenv's `SSL_CERT_FILE` default should also come from `NIX_SSL_CERT_FILE`, but that's a world rebuild.
