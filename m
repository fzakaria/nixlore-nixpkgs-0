From: "danielcavalli" <danielcavalli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/rancher: add containerdConfigTemplateV3 option
Date: Thu, 24 Sep 2026 14:44:17 +0000
Message-ID: <566534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566534
X-GitHub-Login: danielcavalli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

K3s and RKE2 ship containerd 2 and read `/var/lib/rancher/<name>/agent/etc/containerd/config-v3.toml.tmpl` first. Only when it is absent do they read `config.toml.tmpl`, and then they render containerd's legacy version 2 configuration ([K3s docs](https://docs.k3s.io/advanced#configuring-containerd), [RKE2 docs](https://docs.rke2.io/advanced#configuring-containerd), [K3s source](https://github.com/k3s-io/k3s/blob/v1.34.11%2Bk3s1/pkg/agent/containerd/config.go#L30-L64)). Every packaged version (1.34 and later) does this. `services.{k3s,rke2}.containerdConfigTemplate` writes `config.toml.tmpl`, so there is no way to provide a version 3 template.

This PR:

- adds `containerdConfigTemplateV3`, which writes `config-v3.toml.tmpl`, and exposes that path in `paths`;
- states in both option descriptions which template takes precedence;
- warns when only `containerdConfigTemplate` is set, since containerd 2 prefers version 3, and when both are set, since `containerdConfigTemplate` is then ignored;
- extends the `configuration` test with a specialisation that sets the new option and checks that the rendered config uses version 3 and ignores the version 2 template.

Existing configurations render as before. As with `containerdConfigTemplate`, unsetting `containerdConfigTemplateV3` does not remove a template file that was already created.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests]: `nixosTests.k3s.configuration.k3s_1_{34,35,36,37}` and `nixosTests.rke2.configuration.rke2_1_{34,35,36,37}` pass with this change merged into master 69a882fc0.
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

## Use of AI tools

I prepared this change with Claude Code (Claude Opus 5.5). It found the problem while setting up a gVisor runtime on K3s 1.35, wrote the patch, the warnings and the test, and drafted this description. I reviewed the change and the K3s and RKE2 behaviour it relies on, and ran the tests listed above. The commit carries an `Assisted-by:` trailer.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/566534
base-commit: 69a882fc020531e6458f8121455804d775d27647
