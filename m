From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/25] [26.05] tailscale: 1.98.10 -> 1.104.4
Date: Wed, 28 Oct 2026 12:56:08 +0000
Message-ID: <580040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580040
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a manual backport of #579890 to the `release-26.05` branch, as requested in https://github.com/NixOS/nixpkgs/pull/579890#issuecomment-6465390739.

Tailscale 1.104.4 contains a large batch of security fixes, mostly in Tailscale SSH (`ssh/tailssh`).

The list:

* a new privileged monitor process for sessions
* an extended denylist for dangerous environment variables
* a rule that private host keys are written as 0600
* fixes to policy enforcement
* fixes to session recording
* fixes to forwarding as the bound user
* fixes to `ipn/ipnlocal` serve (for instance, the tailscaled socket could be served, and app capabilities leaked between mounts)
* fixes to `derp/derphttp` (I didn't look into this one in detail)
 
Upstream has not and will not be releasing a 1.98.x patch with these fixes, so moving to 1.104.4 is the only way to get them on 26.05.

Tailscale clients stay compatible across minor versions, so this fits into Nixpkgs backport rules.

I backported the 25 commits that touch `pkgs/by-name/ta/tailscale` on master since 1.98.10, cherry-picked with `-x` in order (`a89659eb86b71` … `c766862f70d4a`).

I did not backport two `nixos/tailscale` module changes:
- 72c5bfd80ef45 which changes how autoconnect orders against `multi-user.target`
- 0b00b599ac26f which adds the `relayServerPort` option.

In my view, these are behavior or feature changes to the module and are not needed for the security fixes.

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
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/580040
base-commit: 624b3b810e2062503d176016005833fdd93aa8ef
