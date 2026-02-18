From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/68] various: move prometheus packages to pkgs/by-name
Date: Wed, 18 Feb 2026 21:39:42 +0000
Message-ID: <491874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491874
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

move was done with the following on-the-fly script
```fish
for i in (set regex '([a-z0-9-_]* =\s*callPackage ../servers/monitoring/prometheus/[a-z0-9-_.]*\s*\{\s*\};)'; rg -U $regex top-level/all-packages.nix | sd $regex '${1}|' | tr -d \n | tr '|' \n | sd ' +' ' ')
      set name (string split ' ' $i -f2)
      set oldpath (string split ' ' $i -f5 | cut -d/ -f2-)
      set newdir by-name/(string sub -l2 $name)/$name
      mkdir -p $newdir
      mv $oldpath $newdir/package.nix
      sd "$name =\s*callPackage ../servers/monitoring/prometheus/[a-z0-9-_.]*\s*\{\s*\};" '' top-level/all-packages.nix
      nixfmt top-level/all-packages.nix
      git add top-level/all-packages.nix $oldpath $newdir
      git commit -m --no-gpg-sign "$name: move to pkgs/by-name" -m "this shouldn't create any rebuilds"
end
```
i `git rebase -i`'d afterwards to move the patch for prometheus-idrac-exporter as well and sign all commits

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
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/491874
base-commit: e28e21cf10e8020b2eecf400b30efd299535f6a8
