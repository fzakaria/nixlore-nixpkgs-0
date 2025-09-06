From: "perihelion00" <perihelion00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] apophenia: init at 1.0
Date: Sat, 06 Sep 2025 08:04:57 +0000
Message-ID: <440614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440614
X-GitHub-Login: perihelion00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**apophenia: init at 1.0**

Adds Apophenia statistical C library (pkg branch).

* Homepage: [http://apophenia.info/](http://apophenia.info/)
* License: GPL-2.0-or-later
* Maintainer: @perihelion00

### Notes

* Uses `fetchFromGitHub` at `rev = "pkg"`.
* `enableParallelBuilding = true`.
* Adds `gsl.dev` and `sqlite.dev` as `buildInputs` and `propagatedBuildInputs`.
* Fixes upstream `.pc` for smooth use in pure shells:

  * Ensures `Cflags: -I$out/include`.
  * Vendors `gsl.pc` and `sqlite3.pc` into `$out/lib/pkgconfig/` so `Requires:` resolves without extra env.
* Verified `pkg-config --cflags --libs apophenia` and a trivial compile work in a pure shell.

Build/usage sanity:
```sh
nix-build -A apophenia
nix-shell -I nixpkgs=. --pure -p apophenia pkg-config --run "pkg-config --cflags --libs apophenia"
nix-shell -I nixpkgs=. --pure -p apophenia gcc --run '
cat > t.c <<EOF
#include <apop.h>
int main(){ return 0; }
EOF
gcc t.c $(pkg-config --cflags --libs apophenia)
'
```
---

## Things done

* Built on platform:

  * [x] x86\_64-linux
  * [ ] aarch64-linux
  * [ ] x86\_64-darwin
  * [ ] aarch64-darwin
* Tested, as applicable:

  * [ ] [[NixOS tests](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests)] in \[nixos/tests].
  * [ ] [[Package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)] at `passthru.tests`.
  * [ ] Tests in \[lib/tests] or \[pkgs/test] for functions and "core" functionality.
* [ ] Ran `nixpkgs-review` on this PR. See [[nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)].
* [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
* Nixpkgs Release Notes

  * [ ] Package update: when the change is major or breaking.
* NixOS Release Notes

  * [ ] Module addition: when adding a new NixOS module.
  * [ ] Module update: when the change is significant.
* [x] Fits \[CONTRIBUTING.md], \[pkgs/README.md], \[maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

Additional reviewers: happy to adjust if maintainers prefer not to vendor `.pc` files; alternative is to rely solely on propagation and upstream `.pc` behavior.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/440614
base-commit: af0748987e0a84f0020394daed7788be909c23ab
