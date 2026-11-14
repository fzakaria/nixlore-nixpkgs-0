From: "fvasquez" <fvasquez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/clevis-luks-askpass: build clevis against the initrd systemd
Date: Sat, 14 Nov 2026 04:00:01 +0000
Message-ID: <587954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587954
X-GitHub-Login: fvasquez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`clevis-luks-askpass` embeds the absolute path to `systemd-reply-password`
at build time, from the `systemd` it is built against (`pkgs.systemd`).
Since 7dd02a6 (#577812), `config.systemd.package` applies
`systemd-search-path.patch` on top of `pkgs.systemd`, so the initrd only
contains the reply helper from a different store path. clevis recovers
the passphrase from tang/TPM but cannot hand it to systemd, and
`nixosTests.installer.clevisLuksAskpass` has failed on Hydra since it
started being built (e.g. https://hydra.nixos.org/build/353183765):

    clevis-luks-askpass-wrapped: line 61: /nix/store/…-systemd-262/lib/systemd/systemd-reply-password: No such file or directory

This builds the clevis used in the initrd against
`boot.initrd.systemd.package`, and takes the reply helper from that same
package, so the embedded path always matches what is in the initrd.
Since this variant differs from `pkgs.clevis`, the offline installer could not
build it, so the installer test now includes it in `system.extraDependencies`.
Only systems that enable `boot.initrd.clevisLuksAskpass` are affected; 
plain systems and `boot.initrd.clevis` evaluate to identical system 
derivations (with documentation disabled).

`clevisLuksAskpassFallback` fails for an unrelated reason, fixed in #587955.

ZHF: #584347

cc @cotrone (author of #491919) @gaelj (clevis maintainer)

AI disclosure: the root-cause investigation, the fix and this description
were produced with Claude Code (Claude Opus 5.5) and reviewed by me.
Verified locally on x86_64-linux: `nixosTests.installer.clevisLuksAskpass`
fails on master with the error above and passes with this change (≈290s).

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/587954
base-commit: 0b9dcd2e9a6d0ce1ddb6c1bc0d31cb9a5e4176e5
