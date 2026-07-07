From: "TyceHerrman" <TyceHerrman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] proton-vpn: 6.5.0 -> 6.5.1
Date: Tue, 07 Jul 2026 22:40:26 +0000
Message-ID: <539399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539399
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the macOS Proton VPN package to 6.5.1.

The Darwin package was tracking GitHub release assets, but Proton publishes some macOS patch releases through its Sparkle/CDN updater feed without a matching GitHub release asset. This switches the Darwin source to the Proton download CDN and has the update script follow Sparkle, validate the expected URL/hash, and update only `pkgs/by-name/pr/proton-vpn/darwin.nix`.


Automation disclosure: this PR summary was prepared with OpenAI Codex (GPT-5).

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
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

Validation run:

```console
$ git diff --check upstream/master..HEAD
$ nix-instantiate --eval --strict -A proton-vpn.version --system aarch64-darwin
"6.5.1"
$ nix-instantiate --eval --strict -A proton-vpn.updateScript --system aarch64-darwin
"/nix/store/s987q8v3b43rvz0dk3vfxa2awqy7qgcq-proton-vpn-update-script/bin/proton-vpn-update-script"
$ nix-shell maintainers/scripts/update.nix --argstr package proton-vpn --arg skip-prompt true
$ nix-build -A proton-vpn --no-out-link
/nix/store/h9mfj5g1ghsa395wwz3m8rrnz20ncid0-proton-vpn-6.5.1
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/539399
base-commit: bf6ae5e1180cc763972a9b8a8d336dd90572b367
