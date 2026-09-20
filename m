From: "reinthal" <reinthal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: cyberstrike on aarch64-linux (node_modules FOD hash is x86_64-only)
Date: Sun, 20 Sep 2026 20:44:28 +0000
Message-ID: <565337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/565337
X-GitHub-Login: reinthal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [!NOTE]
> **This issue was AI-generated** (Claude Code, while debugging a failed rebuild on my machine). Apologies for not writing it up by hand — I don't have the time right now, but the diagnosis below was verified by actually building the package, so I figured a report was better than none. — @reinthal

### Nixpkgs version

- Unstable (26.11), nixpkgs rev `421eebfd0ec7bccd4abe826ce62d7e6e83129493`

### Describe the bug

`cyberstrike` 1.1.15 fails to build on `aarch64-linux`:
```
building cyberstrike-linux-arm64
11227 | var module = await import(`@opentui/core-${process.platform}-${process.arch}/index.ts`);
                                  ^
error: Could not resolve: "@opentui/core-linux-arm64/index.ts". Maybe you need to "bun install"?
    at /build/source/node_modules/.bun/@opentui+core@0.1.88+8e67d58793ed4a15/node_modules/@opentui/core/index-nkrr8a4c.js:11227:27

Bun v1.3.13 (Linux arm64)
```
### Cause

The `node_modules` fixed-output derivation runs `bun install --cpu=<arch> --os=<os>`, so its contents are platform-specific, but the package declares a single `outputHash` for all platforms:
```nix
outputHash = "sha256-O5p/2+14dFt/gbONLVSvqPdNmLgQ8L+cUTGp81Rm0js=";
```
That hash corresponds to the x86_64-linux result. Since FOD store paths are determined by the hash, on aarch64-linux the x86_64 output gets substituted/reused, and it only contains `@opentui+core-linux-x64@0.1.88` — `@opentui/core-linux-arm64` is never fetched, and the main build fails to resolve it.

### Steps to reproduce

On an `aarch64-linux` machine:
```
nix build nixpkgs#cyberstrike
```
### Expected behaviour

Package builds on aarch64-linux (and presumably the darwin platforms, which I could not test).

### Suggested fix

Use a per-system hash for `node_modules`, the same way `opencode` handles it. For `aarch64-linux` the correct hash is:
```
sha256-cixPB97YgEDuohCci38ZdjXfvTqCs3ihNIlRt4Go5RU=
```
With that hash overridden the package builds and runs fine on aarch64-linux (Asahi). Workaround overlay:
```nix
cyberstrike = prev.cyberstrike.overrideAttrs (old: {
  node_modules = old.node_modules.overrideAttrs (nmOld: {
    outputHash =
      if prev.stdenv.hostPlatform.system == "aarch64-linux"
      then "sha256-cixPB97YgEDuohCci38ZdjXfvTqCs3ihNIlRt4Go5RU="
      else nmOld.outputHash;
  });
});
```
Alternatively, restrict `meta.platforms` to the platforms whose hash is actually known.

### Notify maintainers

@fabaff

---
GitHub: https://github.com/NixOS/nixpkgs/issues/565337
