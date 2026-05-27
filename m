From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] tree-sitter-grammars: fix build
Date: Wed, 27 May 2026 15:15:13 +0000
Message-ID: <524887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524887
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i saw some python tree sitter binding failures on hydra

  copied from zh.fail
[nixpkgs.python313Packages.tree-sitter-grammars.tree-sitter-agda.aarch64-darwin](https://hydra.nixos.org/build/329748370)	python3.13-python-tree-sitter-agda-1.3.3	aarch64-darwin	Failed
[nixpkgs.python313Packages.tree-sitter-grammars.tree-sitter-agda.aarch64-linux](https://hydra.nixos.org/build/329741161)	python3.13-python-tree-sitter-agda-1.3.3	aarch64-linux	Failed
[nixpkgs.python313Packages.tree-sitter-grammars.tree-sitter-agda.x86_64-darwin](https://hydra.nixos.org/build/329748358)	python3.13-python-tree-sitter-agda-1.3.3	x86_64-darwin	Failed
[nixpkgs.python313Packages.tree-sitter-grammars.tree-sitter-agda.x86_64-linux](https://hydra.nixos.org/build/329741149)	python3.13-python-tree-sitter-agda-1.3.3	x86_64-linux	Failed
[nixpkgs.python313Packages.tree-sitter-grammars.tree-sitter-fstar.aarch64-darwin](https://hydra.nixos.org/build/329748602)	python3.13-python-tree-sitter-fstar-0+unstable20260314	aarch64-darwin	Failed
[nixpkgs.python313Packages.tree-sitter-grammars.tree-sitter-fstar.aarch64-linux](https://hydra.nixos.org/build/329741266)	python3.13-python-tree-sitter-fstar-0+unstable20260314	aarch64-linux	Failed
[nixpkgs.python313Packages.tree-sitter-grammars.tree-sitter-fstar.x86_64-darwin](https://hydra.nixos.org/build/329748600)	python3.13-python-tree-sitter-fstar-0+unstable20260314	x86_64-darwin	Failed
[nixpkgs.python313Packages.tree-sitter-grammars.tree-sitter-fstar.x86_64-linux](https://hydra.nixos.org/build/329741270)	python3.13-python-tree-sitter-fstar-0+unstable20260314	x86_64-linux	Failed
[nixpkgs.python313Packages.tree-sitter-grammars.tree-sitter-go-template-helm.aarch64-darwin](https://hydra.nixos.org/build/329748722)	python3.13-python-tree-sitter-go-template-helm-0+unstable20260321	aarch64-darwin	Failed
[nixpkgs.python313Packages.tree-sitter-grammars.tree-sitter-go-template-helm.aarch64-linux](https://hydra.nixos.org/build/329741301)	python3.13-python-tree-sitter-go-template-helm-0+unstable20260321	aarch64-linux	Failed
[nixpkgs.python313Packages.tree-sitter-grammars.tree-sitter-go-template-helm.x86_64-darwin](https://hydra.nixos.org/build/329748669)	python3.13-python-tree-sitter-go-template-helm-0+unstable20260321	x86_64-darwin	Failed
[nixpkgs.python313Packages.tree-sitter-grammars.tree-sitter-go-template-helm.x86_64-linux](https://hydra.nixos.org/build/329741298)	python3.13-python-tree-sitter-go-template-helm-0+unstable20260321	x86_64-linux	Failed
[nixpkgs.python313Packages.tree-sitter-grammars.tree-sitter-gren.aarch64-darwin](https://hydra.nixos.org/build/329748689)	python3.13-python-tree-sitter-gren-2.0.0+unstable20250503	aarch64-darwin	Failed
[nixpkgs.python313Packages.tree-sitter-grammars.tree-sitter-gren.aarch64-linux](https://hydra.nixos.org/build/329741313)	python3.13-python-tree-sitter-gren-2.0.0+unstable20250503	aarch64-linux	Failed
[nixpkgs.python313Packages.tree-sitter-grammars.tree-sitter-gren.x86_64-darwin](https://hydra.nixos.org/build/329748742)	python3.13-python-tree-sitter-gren-2.0.0+unstable20250503	x86_64-darwin	Failed
[nixpkgs.python313Packages.tree-sitter-grammars.tree-sitter-gren.x86_64-linux](https://hydra.nixos.org/build/329741312)	python3.13-python-tree-sitter-gren-2.0.0+unstable20250503	x86_64-linux	Failed
[nixpkgs.python313Packages.tree-sitter-grammars.tree-sitter-opam.aarch64-darwin](https://hydra.nixos.org/build/329749020)	python3.13-python-tree-sitter-opam-0+unstable20260405	aarch64-darwin	Failed
[nixpkgs.python313Packages.tree-sitter-grammars.tree-sitter-opam.aarch64-linux](https://hydra.nixos.org/build/329741478)	python3.13-python-tree-sitter-opam-0+unstable20260405	aarch64-linux	Failed
[nixpkgs.python313Packages.tree-sitter-grammars.tree-sitter-opam.x86_64-darwin](https://hydra.nixos.org/build/329748976)	python3.13-python-tree-sitter-opam-0+unstable20260405	x86_64-darwin	Failed
[nixpkgs.python313Packages.tree-sitter-grammars.tree-sitter-opam.x86_64-linux](https://hydra.nixos.org/build/329741474)	python3.13-python-tree-sitter-opam-0+unstable20260405	x86_64-linux	Failed
[nixpkgs.python313Packages.tree-sitter-grammars.tree-sitter-quint.aarch64-darwin](https://hydra.nixos.org/build/329749103)	python3.13-python-tree-sitter-quint-0+unstable20250409	aarch64-darwin	Failed
[nixpkgs.python313Packages.tree-sitter-grammars.tree-sitter-quint.aarch64-linux](https://hydra.nixos.org/build/329741528)	python3.13-python-tree-sitter-quint-0+unstable20250409	aarch64-linux	Failed
[nixpkgs.python313Packages.tree-sitter-grammars.tree-sitter-quint.x86_64-darwin](https://hydra.nixos.org/build/329749105)	python3.13-python-tree-sitter-quint-0+unstable20250409	x86_64-darwin	Failed
[nixpkgs.python313Packages.tree-sitter-grammars.tree-sitter-quint.x86_64-linux](https://hydra.nixos.org/build/329741556)	python3.13-python-tree-sitter-quint-0+unstable20250409	x86_64-linux	Failed
[nixpkgs.python313Packages.tree-sitter-grammars.tree-sitter-strace.aarch64-darwin](https://hydra.nixos.org/build/329749320)	python3.13-python-tree-sitter-strace-0+unstable20251221	aarch64-darwin	Failed
[nixpkgs.python313Packages.tree-sitter-grammars.tree-sitter-strace.aarch64-linux](https://hydra.nixos.org/build/329741573)	python3.13-python-tree-sitter-strace-0+unstable20251221	aarch64-linux	Failed
[nixpkgs.python313Packages.tree-sitter-grammars.tree-sitter-strace.x86_64-darwin](https://hydra.nixos.org/build/329749250)	python3.13-python-tree-sitter-strace-0+unstable20251221	x86_64-darwin	Failed
[nixpkgs.python313Packages.tree-sitter-grammars.tree-sitter-strace.x86_64-linux](https://hydra.nixos.org/build/329741574)	python3.13-python-tree-sitter-strace-0+unstable20251221	x86_64-linux	Failed
[nixpkgs.python313Packages.tree-sitter-grammars.tree-sitter-tact.aarch64-darwin](https://hydra.nixos.org/build/329749253)	python3.13-python-tree-sitter-tact-1.6.0+unstable20250501	aarch64-darwin	Failed
[nixpkgs.python313Packages.tree-sitter-grammars.tree-sitter-tact.aarch64-linux](https://hydra.nixos.org/build/329741591)	python3.13-python-tree-sitter-tact-1.6.0+unstable20250501	aarch64-linux	Failed
[nixpkgs.python313Packages.tree-sitter-grammars.tree-sitter-tact.x86_64-darwin](https://hydra.nixos.org/build/329749312)	python3.13-python-tree-sitter-tact-1.6.0+unstable20250501	x86_64-darwin	Failed
[nixpkgs.python313Packages.tree-sitter-grammars.tree-sitter-tact.x86_64-linux](https://hydra.nixos.org/build/329741590)	python3.13-python-tree-sitter-tact-1.6.0+unstable20250501	x86_64-linux	Failed
[nixpkgs.python313Packages.tree-sitter-grammars.tree-sitter-vue.aarch64-darwin](https://hydra.nixos.org/build/329749366)	python3.13-python-tree-sitter-vue-0.1.0	aarch64-darwin	Failed
[nixpkgs.python313Packages.tree-sitter-grammars.tree-sitter-vue.aarch64-linux](https://hydra.nixos.org/build/329741649)	python3.13-python-tree-sitter-vue-0.1.0	aarch64-linux	Failed
[nixpkgs.python313Packages.tree-sitter-grammars.tree-sitter-vue.x86_64-darwin](https://hydra.nixos.org/build/329749426)	python3.13-python-tree-sitter-vue-0.1.0	x86_64-darwin	Failed
[nixpkgs.python313Packages.tree-sitter-grammars.tree-sitter-vue.x86_64-linux](https://hydra.nixos.org/build/329741665)	python3.13-python-tree-sitter-vue-0.1.0	x86_64-linux	Failed
[nixpkgs.python314Packages.tree-sitter-grammars.tree-sitter-agda.aarch64-darwin](https://hydra.nixos.org/build/329749913)	python3.14-python-tree-sitter-agda-1.3.3	aarch64-darwin	Failed
[nixpkgs.python314Packages.tree-sitter-grammars.tree-sitter-agda.aarch64-linux](https://hydra.nixos.org/build/329742007)	python3.14-python-tree-sitter-agda-1.3.3	aarch64-linux	Failed
[nixpkgs.python314Packages.tree-sitter-grammars.tree-sitter-agda.x86_64-darwin](https://hydra.nixos.org/build/329749931)	python3.14-python-tree-sitter-agda-1.3.3	x86_64-darwin	Failed
[nixpkgs.python314Packages.tree-sitter-grammars.tree-sitter-agda.x86_64-linux](https://hydra.nixos.org/build/329742003)	python3.14-python-tree-sitter-agda-1.3.3	x86_64-linux	Failed
[nixpkgs.python314Packages.tree-sitter-grammars.tree-sitter-fstar.aarch64-darwin](https://hydra.nixos.org/build/329750155)	python3.14-python-tree-sitter-fstar-0+unstable20260314	aarch64-darwin	Failed
[nixpkgs.python314Packages.tree-sitter-grammars.tree-sitter-fstar.aarch64-linux](https://hydra.nixos.org/build/329742112)	python3.14-python-tree-sitter-fstar-0+unstable20260314	aarch64-linux	Failed
[nixpkgs.python314Packages.tree-sitter-grammars.tree-sitter-fstar.x86_64-darwin](https://hydra.nixos.org/build/329750239)	python3.14-python-tree-sitter-fstar-0+unstable20260314	x86_64-darwin	Failed
[nixpkgs.python314Packages.tree-sitter-grammars.tree-sitter-fstar.x86_64-linux](https://hydra.nixos.org/build/329742110)	python3.14-python-tree-sitter-fstar-0+unstable20260314	x86_64-linux	Failed
[nixpkgs.python314Packages.tree-sitter-grammars.tree-sitter-go-template-helm.aarch64-darwin](https://hydra.nixos.org/build/329750263)	python3.14-python-tree-sitter-go-template-helm-0+unstable20260321	aarch64-darwin	Failed
[nixpkgs.python314Packages.tree-sitter-grammars.tree-sitter-go-template-helm.aarch64-linux](https://hydra.nixos.org/build/329742141)	python3.14-python-tree-sitter-go-template-helm-0+unstable20260321	aarch64-linux	Failed
[nixpkgs.python314Packages.tree-sitter-grammars.tree-sitter-go-template-helm.x86_64-darwin](https://hydra.nixos.org/build/329750224)	python3.14-python-tree-sitter-go-template-helm-0+unstable20260321	x86_64-darwin	Failed
[nixpkgs.python314Packages.tree-sitter-grammars.tree-sitter-go-template-helm.x86_64-linux](https://hydra.nixos.org/build/329742142)	python3.14-python-tree-sitter-go-template-helm-0+unstable20260321	x86_64-linux	Failed
[nixpkgs.python314Packages.tree-sitter-grammars.tree-sitter-gren.aarch64-darwin](https://hydra.nixos.org/build/329750265)	python3.14-python-tree-sitter-gren-2.0.0+unstable20250503	aarch64-darwin	Failed
[nixpkgs.python314Packages.tree-sitter-grammars.tree-sitter-gren.aarch64-linux](https://hydra.nixos.org/build/329742163)	python3.14-python-tree-sitter-gren-2.0.0+unstable20250503	aarch64-linux	Failed
[nixpkgs.python314Packages.tree-sitter-grammars.tree-sitter-gren.x86_64-darwin](https://hydra.nixos.org/build/329750321)	python3.14-python-tree-sitter-gren-2.0.0+unstable20250503	x86_64-darwin	Failed
[nixpkgs.python314Packages.tree-sitter-grammars.tree-sitter-gren.x86_64-linux](https://hydra.nixos.org/build/329742156)	python3.14-python-tree-sitter-gren-2.0.0+unstable20250503	x86_64-linux	Failed
[nixpkgs.python314Packages.tree-sitter-grammars.tree-sitter-opam.aarch64-darwin](https://hydra.nixos.org/build/329750579)	python3.14-python-tree-sitter-opam-0+unstable20260405	aarch64-darwin	Failed
[nixpkgs.python314Packages.tree-sitter-grammars.tree-sitter-opam.aarch64-linux](https://hydra.nixos.org/build/329742333)	python3.14-python-tree-sitter-opam-0+unstable20260405	aarch64-linux	Failed
[nixpkgs.python314Packages.tree-sitter-grammars.tree-sitter-opam.x86_64-darwin](https://hydra.nixos.org/build/329750525)	python3.14-python-tree-sitter-opam-0+unstable20260405	x86_64-darwin	Failed
[nixpkgs.python314Packages.tree-sitter-grammars.tree-sitter-opam.x86_64-linux](https://hydra.nixos.org/build/329742298)	python3.14-python-tree-sitter-opam-0+unstable20260405	x86_64-linux	Failed
[nixpkgs.python314Packages.tree-sitter-grammars.tree-sitter-quint.aarch64-darwin](https://hydra.nixos.org/build/329750653)	python3.14-python-tree-sitter-quint-0+unstable20250409	aarch64-darwin	Failed
[nixpkgs.python314Packages.tree-sitter-grammars.tree-sitter-quint.aarch64-linux](https://hydra.nixos.org/build/329742381)	python3.14-python-tree-sitter-quint-0+unstable20250409	aarch64-linux	Failed
[nixpkgs.python314Packages.tree-sitter-grammars.tree-sitter-quint.x86_64-darwin](https://hydra.nixos.org/build/329750654)	python3.14-python-tree-sitter-quint-0+unstable20250409	x86_64-darwin	Failed
[nixpkgs.python314Packages.tree-sitter-grammars.tree-sitter-quint.x86_64-linux](https://hydra.nixos.org/build/329742372)	python3.14-python-tree-sitter-quint-0+unstable20250409	x86_64-linux	Failed
[nixpkgs.python314Packages.tree-sitter-grammars.tree-sitter-strace.aarch64-darwin](https://hydra.nixos.org/build/329750791)	python3.14-python-tree-sitter-strace-0+unstable20251221	aarch64-darwin	Failed
[nixpkgs.python314Packages.tree-sitter-grammars.tree-sitter-strace.aarch64-linux](https://hydra.nixos.org/build/329742438)	python3.14-python-tree-sitter-strace-0+unstable20251221	aarch64-linux	Failed
[nixpkgs.python314Packages.tree-sitter-grammars.tree-sitter-strace.x86_64-darwin](https://hydra.nixos.org/build/329750765)	python3.14-python-tree-sitter-strace-0+unstable20251221	x86_64-darwin	Failed
[nixpkgs.python314Packages.tree-sitter-grammars.tree-sitter-strace.x86_64-linux](https://hydra.nixos.org/build/329742458)	python3.14-python-tree-sitter-strace-0+unstable20251221	x86_64-linux	Failed
[nixpkgs.python314Packages.tree-sitter-grammars.tree-sitter-tact.aarch64-darwin](https://hydra.nixos.org/build/329750803)	python3.14-python-tree-sitter-tact-1.6.0+unstable20250501	aarch64-darwin	Failed
[nixpkgs.python314Packages.tree-sitter-grammars.tree-sitter-tact.aarch64-linux](https://hydra.nixos.org/build/329742433)	python3.14-python-tree-sitter-tact-1.6.0+unstable20250501	aarch64-linux	Failed
[nixpkgs.python314Packages.tree-sitter-grammars.tree-sitter-tact.x86_64-darwin](https://hydra.nixos.org/build/329750809)	python3.14-python-tree-sitter-tact-1.6.0+unstable20250501	x86_64-darwin	Failed
[nixpkgs.python314Packages.tree-sitter-grammars.tree-sitter-tact.x86_64-linux](https://hydra.nixos.org/build/329742488)	python3.14-python-tree-sitter-tact-1.6.0+unstable20250501	x86_64-linux	Failed
[nixpkgs.python314Packages.tree-sitter-grammars.tree-sitter-vue.aarch64-darwin](https://hydra.nixos.org/build/329750925)	python3.14-python-tree-sitter-vue-0.1.0	aarch64-darwin	Failed
[nixpkgs.python314Packages.tree-sitter-grammars.tree-sitter-vue.aarch64-linux](https://hydra.nixos.org/build/329742535)	python3.14-python-tree-sitter-vue-0.1.0	aarch64-linux	Failed
[nixpkgs.python314Packages.tree-sitter-grammars.tree-sitter-vue.x86_64-darwin](https://hydra.nixos.org/build/329750919)	python3.14-python-tree-sitter-vue-0.1.0	x86_64-darwin	Failed
[nixpkgs.python314Packages.tree-sitter-grammars.tree-sitter-vue.x86_64-linux](https://hydra.nixos.org/build/329742494)	python3.14-python-tree-sitter-vue-0.1.0	x86_64-linux	Failed

## Things done

- Built on platform:
  - [x] x86_64-linux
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
- [x] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/524887
base-commit: a09ffe51cfdc37950f14286593605ce64f76cc93
