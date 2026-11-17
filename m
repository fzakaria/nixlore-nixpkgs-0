From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/kanidm: add mail-sender options and service
Date: Tue, 17 Nov 2026 11:10:07 +0000
Message-ID: <589462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589462
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds configuration and systemd service for the Kanidm mail-sender service.
Upstream documentation for the feature: https://kanidm.github.io/kanidm/stable/email_setup.html

I'm currently running this on my server and it works great for me.

I mostly based the service config off of the unixd service, and I'm not super familiar with systemd hardening, so please let me know if I should add or remove things.

Currently, the only options for it are to enable the service and supply a secret configuration file. I'd prefer to have a separate settings option and just write the secrets into the file at runtime, but the way the service  works is that the API token and the mail password are stored in the configuration file, and I don't know what the "best"/preferred way of writing a config file at runtime for nixos/kanidm, so for now it's just the whole configuration file. (I am willing to work on an alternative method if one is decided on, though)

I just wanted to try and get a first pass of this feature in a PR and maybe integrated into the module since seemingly nobody has yet, but maybe with some feedback we can get something we're all happy with.

Also, the changes I've made caused significant formatting changes to the module, so to make the diff easier to review I've split my changes and a formatting pass into two different commits. I can squash these before merging if desired.

cc maintainers: @adamcstephens @Flakebi @oddlama

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/589462
base-commit: 4e192cac171f3184739c6095d9d259e3efc24473
