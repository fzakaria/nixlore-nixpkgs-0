From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/iso-image: Implement the "Ventoy Compatible" protocol
Date: Fri, 22 Aug 2025 03:25:32 +0000
Message-ID: <435753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435753
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With plans to make systemd initrd the default in the near future, we need to acknowledge Ventoy. Ventoy is an extremely popular tool to boot ISOs without imaging them directly to a drive. We've seen countless users struggle with NixOS because our ISOs are a little unreliable with Ventoy. With systemd initrd, that problem is going to get even worse. Without going into too much detail, Ventoy gets confused by the `/nix/store` structure, and the systemd initrd nix store is even more confusing to it.

However, Ventoy does offer a compatibility protocol, which is surprisingly good. By opting into the protocol, we opt out of Ventoy mangling our initrd in broken and unreliable ways. Instead, it passes a table to us and gives us complete control over the boot logic; no outside interference. The one quirk with the protocol is that, on legacy BIOS systems, the default configuration most users will have on their Ventoy drive does not use ACPI as the mechanism to pass the table in; instead we have to scan a small portion of `/dev/mem`. This is pretty janky, but at least it's still in our control.

Ventoy has its own scripts to implement this protocol, but I found it unacceptably low quality, and difficult to use anyway. With our own Rust program we can have high quality, reliable support for Ventoy out of the box.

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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/435753
base-commit: 636d8f84870a72791b550396f4679807a46bad11
