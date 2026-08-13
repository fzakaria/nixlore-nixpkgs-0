From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/rancher: redeploy autoDeployCharts when the chart package changes
Date: Thu, 13 Aug 2026 15:31:53 +0000
Message-ID: <552325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552325
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

`services.k3s` and `services.rke2` generate a `HelmChart` custom resource for each entry in `autoDeployCharts`. The `spec.chart` URL only depended on the chart name, so swapping the chart package for a derivation with different contents left the on-disk manifest byte-identical. The distro never re-applied the HelmChart CR and helm-controller never upgraded the chart.

This change appends the chart's store-path hash to the `spec.chart` URL as a query string (e.g. `.../chart.tgz?v=<storehash>`). The static file server ignores the query string, but the manifest bytes now change whenever the chart derivation changes, which makes the distro re-apply the HelmChart CR and helm-controller upgrade the chart.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

## Test

Added an end-to-end test (`nixos/tests/rancher/auto-deploy-upgrade.nix`) that declares a chart, switches to a NixOS specialisation declaring the same chart name and version with different contents, and asserts the cluster runs the new chart's job. Verified with `nix-build -A nixosTests.k3s.all.auto-deploy-upgrade-k3s_1_36`:

- **Passes** with this change (both subtests, test script finished in ~76s).
- **Fails** without it (the chart job is never recreated, subtest times out), confirming the test covers the redeploy behavior.

Assisted-by: OpenCode + DeepSeek v4 Flash

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/552325
base-commit: 22f39d0f0760fb0324ed17b22dc239f53a7e21d9
