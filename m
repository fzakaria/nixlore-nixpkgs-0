From: "teekennedy" <teekennedy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] k3s_1_37: add missing embedded gateway-api-crd helm chart
Date: Thu, 22 Oct 2026 22:38:42 +0000
Message-ID: <577556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577556
X-GitHub-Login: teekennedy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

k3s 1.37 added a gateway-api-crd HelmChart manifest ([release note](https://docs.k3s.io/blog/2026/09/10/K3s-1.37-release#first-class-gateway-api-integration-)), but the builder only embeds the traefik and traefik-crd charts. On startup, the k3s helm-install job would try and fail to install gateway-api-crd:

> failed to fetch https://10.43.0.1:443/static/charts/gateway-api-crd-1.6.103.tgz : 404 Not Found

This commit adds the missing manifest, and updates the builders such that they include other HelmChart manifests that k3s adds in the future. It uses the same logic that the upstream k3s build script uses to find and embed its manifests.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`. (see below)
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `ae6bf4e0d70263a2e8f476a0fc870acc27bdff77`

---
### `x86_64-linux`

  ✅ 1 package built:

- k3s_1_37

## Passthru tests (deferred to another PR)

I added a passthru auto_deploy subtest to check for helm-install-crd job failures, and while I was able to get both positive and negative signal from running the tests against k3s_1_37 before and after the addition of the gateway-api-crd chart, the test got long and complicated and I've decided to separate it out into another PR.

## Manual testing

I've deployed the k3s_1_37 from my feature branch to my 4-node x86_64-linux NixOS k3s cluster and confirmed that the Gateway API CRDs install successfully and that things are stable and running. See my [k8s-homelab repo](https://github.com/teekennedy/k8s-homelab) for details on that setup.

## Update script testing

I tested that there are no regressions caused by the changes made to `update-script.sh` by running it against minor versions 35, 36, and 37 and confirming that it produced the same files as before (git diff was empty afterward).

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
GitHub: https://github.com/NixOS/nixpkgs/pull/577556
base-commit: 6735f0c300d1bfa4da681b820eae29fcd8e89c2c
