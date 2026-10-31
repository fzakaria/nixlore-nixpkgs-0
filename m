From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/sd-image: fix strict shell checking for `expand-root-partition`
Date: Sat, 31 Oct 2026 10:10:09 +0000
Message-ID: <581325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581325
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I enable strict shell checking globally in all of my `nixosConfigurations` hosts that go through a unified system builder. Under current Nixpkgs, I cannot build any of my live ISO images because strict shell checking *fails* for the `expand-root-partition` service. This PR fixes that.

You can verify most easily by running shellcheck on the built script:
```sh
tmp=$(mktemp)
nix-instantiate nixos \
  -I nixos-config=nixos/modules/installer/sd-card/sd-image-x86_64.nix \
  --eval --raw \
  -A config.systemd.services.expand-root-partition.script > "$tmp"

nix-shell -p shellcheck --run "shellcheck -s bash '$tmp'"
rc=$?
rm -f "$tmp"
exit "$rc"
```
or more slowly through the built system configuration:
```sh
$ nix-build nixos \
  -I nixos-config=nixos/modules/installer/sd-card/sd-image-x86_64.nix \
  -A config.system.build.toplevel \
  --no-out-link
```
Signed-off-by: NotAShelf <raf@notashelf.dev>
Change-Id: Ie62a2fc5c295017e1e78a0ffd2e9cccd6a6a6964

## Things done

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
GitHub: https://github.com/NixOS/nixpkgs/pull/581325
base-commit: f1d71f256d945a42feec8bc6eecb94607c409c64
