From: "MrCyjaneK" <MrCyjaneK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bluebubbles: pulling non-free dependencies without warning
Date: Mon, 08 Sep 2025 16:50:32 +0000
Message-ID: <441250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441250
X-GitHub-Login: MrCyjaneK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

I've ran `nix-shell -p bluebubbles`, without having NIXPKGS_ALLOW_UNFREE=1, and it pulled all dependencies, including proprietary ones.

The issue is coming from bluebubbles using https://pub.dev/packages/objectbox_flutter_libs, which is licensed under APACHE-2.0, but all it does is pull prebuilds (without any sorts of signature or even checksum validation) https://github.com/objectbox/objectbox-dart/blob/main/flutter_libs/linux/CMakeLists.txt#L61 of objectbox_c -> which doesn't even contain source code. This is my second time seeing objectbox (https://github.com/objectbox/objectbox-dart/issues/548#issuecomment-1680714651) in the wild and it's really a shame that their repository is still misleadingly licensed under APACHE-2.0.

I'd like to know if this is intentional (bluebubbles itself is open source, but dependencies it uses and ships are not), or no.

### Steps to reproduce

NIXPKGS_ALLOW_UNFREE=0 nix-shell -p bluebubbles

### Expected behaviour

Showing appropriate warning about bluebubbles using non-free dependencies (like the one I see when doing nix-shell -p minecraft)

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

[nix-shell:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.42-1.qubes.fc37.x86_64, Debian GNU/Linux, 12 (bookworm), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/51nhfjfa76658ya1c1kllzzf7icd641m-nixpkgs/nixpkgs`


### Notify maintainers


@emaryn @zacharyweiss

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/441250
