From: "alberand" <alberand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linux/generate-config: add an option to ignore requested 'no' if not asked
Date: Mon, 23 Nov 2026 15:54:43 +0000
Message-ID: <592167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592167
X-GitHub-Login: alberand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If ignoreConfigErrors is set, we would like to error out if any of the passed options wasn't asked by the kernel configuration system. However, there's many options in linux configuration which depend on other options and are automatically disabled if parent option is disabled.

If user explicitly passed 'no' for parent and child option, the script will fail as kernel configuration system will not ask for child option value (it's 'no' as parent is 'no').

Add an flag to the generate-config.pl to ignore 'no' answers which were not asked by kernel configuration system.

Notes:
    This could be used by a module while merging with default config
    options. For example, EXT4_FS_POSIX_ACL depends on EXT4_FS in
    Kconfig, so disabling the parent drops the child from .config
    entirely and the child's wanted 'no' is never asked:

    # common module default
    structuredExtraConfig = with lib.kernel; {
        EXT4_FS = yes;
        EXT4_FS_POSIX_ACL = yes;  # has to be explicitly enabled
    };

    # variation somewhere else in the code
    structuredExtraConfig = with lib.kernel; {
        EXT4_FS = lib.mkForce no;
        EXT4_FS_POSIX_ACL = lib.mkForce no;  # overrides the default
    };
    ignoreMissingN = true;


## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/592167
base-commit: a2e8b0bae0a6ad2328b216902dbaed410d48186e
