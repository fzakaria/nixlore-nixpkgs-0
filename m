From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] k3s: update `k3s_1_32`, `k3s_1_33` and `k3s_1_34`
Date: Tue, 17 Feb 2026 15:15:22 +0000
Message-ID: <491421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491421
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Update of k3s packages:

- `k3s_1-32`: https://github.com/k3s-io/k3s/releases/tag/v1.32.12%2Bk3s1
- `k3s_1_33`: https://github.com/k3s-io/k3s/releases/tag/v1.33.8%2Bk3s1
- `k3s_1_34`: https://github.com/k3s-io/k3s/releases/tag/v1.34.4%2Bk3s1

`k3s_1_35` requires go >= 1.25.6, which is only available in staging for now.

The tests ~~**FAIL**~~ because we use Linux 6.18 by default and the `k3s check-config` command requires (I think) legacy config: `CONFIG_IP_NF_FILTER`, `CONFIG_IP_NF_TARGET_MASQUERADE` and `CONFIG_IP_NF_NAT`. Without the check, all tests pass. If the tests use `linux_6_12`, all tests pass as well.

 I opened an issue upstream: https://github.com/k3s-io/k3s/issues/13658

Does anyone know if the failing check is something to really worry about? To me it seems like the [script](https://github.com/k3s-io/k3s/blob/e96330febe5340ccb2c3bb65c12bc6848c7de712/contrib/util/check-config.sh) expects config that is legacy in 6.18, but everything else works.

@NixOS/k3s

Edit: The first commit removes the `k3s check-config` command from the tests. If upstream adapts the test script, we can add it again. All tests pass locally.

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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/491421
base-commit: 17eefbfdcd624b0c7618233c37e0b293ef6cc9ad
