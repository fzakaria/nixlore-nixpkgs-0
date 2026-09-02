From: "arntanguy" <arntanguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vimPlugins.notmuch-nvim: init at 0.4.0
Date: Wed, 02 Sep 2026 16:10:04 +0000
Message-ID: <559197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559197
X-GitHub-Login: arntanguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds notmuch-nvim plugin for reading and managing emails within neovim.

This plugin builds lua bindings to libnotmuch c API, and uses them to interact with notmuch email indexing to read/parse emails. I'm not sure if nativeBuildInputs is the right choice for neomuch dependency here, but it works for both running lua checks and at runtime within neovim.

It supports a bunch of applications for displaying attachements/html messages without leaving neovim. They are technically optional, but QoL suffers greatly when they are not present, so I added sane defaults as `runtimeDeps`.
Not sure whether I should make them optional here, or overrideable by the user (one might want to use its prefered app here). As-is, the plugin supports a fixed set of apps for each mime type (e.g w3c and lynx for html, etc).

Also note that there is an existing `notmuch-vim` plugin that is meant for vim, and uses ruby bindings instead of lua. This plugin's relies on `notmuch` derivation providing a `vim` output containing the plugin and ruby gems (defined [here](https://github.com/NixOS/nixpkgs/blob/1983fdc2f30e3ed2a57ee8c61e6315485a31bce6/pkgs/applications/networking/mailreaders/notmuch/default.nix#L129), used [here](https://github.com/NixOS/nixpkgs/blob/e03c6762cddd1561812f2b544428617fb9ebc70e/pkgs/applications/editors/vim/plugins/non-generated/notmuch-vim/default.nix#L7)). This did not seem necessary for integrating with `notmuch-nvim`, so I went the simpler way with automatic generation and overrides here.

This is my first time attempting to package a neovim plugin. Let me know if this is the right approach.

Best regards,
Arnaud

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
- [ ] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/559197
base-commit: 08f887892c4fd53e797b7f788de90fbf61607f36
