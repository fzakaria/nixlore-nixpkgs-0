From: "snue" <snue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] cargo-tauri: hook fix darwin builds and add dontTauriFixup documentation
Date: Sun, 01 Feb 2026 12:35:52 +0000
Message-ID: <485921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485921
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hook additions in #483356 broke the Darwin setup-hook. It ends up with an empty `tauriFixupHook`, which causes a syntax error. See https://github.com/NixOS/nixpkgs/pull/483356#issuecomment-3830905090
```
 nl -ba /nix/store/1f5l63h09c7ny3gn1mkxmhfrnl0h1bkj-tauri-hook/nix-support/setup-hook | head -n 115 | tail -n 10
   106	
   107	tauriFixupHook() {
   108	  # NOTE: This runs as a preFixupPhase and does not replace the original hook.
   109	  
   110	} <== syntax error on this line.
   111	
   112	if [ -z "${dontTauriBuild:-}" ] && [ -z "${buildPhase:-}" ]; then
   113	    buildPhase=tauriBuildHook
   114	fi
   115	
```
I also added `dontTauriFixup` to the hook documentation.

ping @JuliusFreudenberger (for testing?)

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/485921
base-commit: a32aa4e06ce43fa7f59e217fafa033f50a1e30e9
