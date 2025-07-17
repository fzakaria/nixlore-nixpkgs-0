From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fixDarwinDylibNames: use `callPackage`; use `targetPackages.stdenv.cc` for targetPrefix
Date: Thu, 17 Jul 2025 05:09:35 +0000
Message-ID: <425994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425994
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can tell, `fixDarwinDylibNames` is the only user of `darwin.binutils` to discover `targetPrefix` in the tree. Most other places use `stdenv.cc` to find that out; that almost works, but evaluates to the empty string for static builds. The other way to find it is to use `targetPackages.stdenv.cc.targetPrefix`, and it turns out **that** works here.

Along the way, we also prove that `callPackage` works here as well, for a future push to `by-name`.

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [x] `sandbox = true`
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other contributing documentation in corresponding paths.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/425994
base-commit: b42860c32b4c9e902ca04b93baaca39f586952a2
