From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] replaceDirectDependencies: try rewriting with more effort
Date: Mon, 26 Oct 2026 22:18:09 +0000
Message-ID: <579409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579409
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prompted by the remote code execution vulnerability in brotli, I did what perhaps many people did:

```
{ lib, pkgs, ... }:
let
  brotliFixed = pkgs.brotli.overrideAttrs (finalAttrs: old: {
    version = "1.2.1";
    src = pkgs.fetchFromGitHub {
      owner = "google";
      repo = "brotli";
      tag = "v${finalAttrs.version}";
      hash = "sha256-llY72cYffDv0ugsH0p89xIPEbElV4L8u7U/Fe8hT3gI=";
    };
  });
in
{
  system.replaceDependencies.replacements = [
    { oldDependency = pkgs.brotli.lib; newDependency = brotliFixed.lib; }
    { oldDependency = pkgs.brotli.out; newDependency = brotliFixed.out; }
  ];
}
```

While this reduced the number of dependencies on the vulnerable brotli, it did not reduce it to zero. `nix why-depends --all --precise /run/current-system /nix/store/b8g0didzv422qhw67dh67wldkc9wkpdf-brotli-1.2.0-lib` showed entries like:

```
      └───bin/elinks -> /nix/store/6lcpqqz7qzkjvnpa55q9pi0cs870v2xa-elinks-0.20.0/bin/elinks
          → /nix/store/6lcpqqz7qzkjvnpa55q9pi0cs870v2xa-elinks-0.20.0
          └───bin/elinks:
  …...................../nix/store/z615wy8ax8kkyrvq9ck3v3il93y9llmh-elinlinks-0.20.0/lib.BitTorrent…
              → /nix/store/z615wy8ax8kkyrvq9ck3v3il93y9llmh-elinks-0.20.0
```

Note the garbled `elinlinks`. Similarly, there was a garbled `gtk4k4-4.22.4` in addition to the correct `gtk4-4.22.4` etc. The rewritten `6lcpp` elinks contains a reference to a garbled `z615w` "elinlinks", which is interpreted by Nix as the original `z615w` elinks, which references the vulnerable brotli. [(Nix only cares about the hash, not about the (garbled) name.)](https://github.com/NixOS/nix/blob/34ba40f298d02fbf3e9b97f79378e693d1ec4f6c/src/libstore/references.cc#L19)

The garbled strings originate from compiler optimizations, which turn some string operations into vector stores.

This pull request causes `replaceDirectDependencies` to rewrite with more effort: First, the rewrite `oldHash-oldName → newHash-newName` is attempted, as before. But then (only in case `oldName` and `newName` agree), also the new rewrite `oldHash → newHash` is attempted. With this in place, zero references to the vulnerable brotli remain.

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/579409
base-commit: b19dce1d9d0f3c55d9fefceda6e82a10e5245b28
