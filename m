From: "airone01" <airone01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] docker-compose: 5.6.1 -> 5.7.0
Date: Tue, 03 Nov 2026 13:54:42 +0000
Message-ID: <582694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582694
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some API breaking changes worth noting.

> ℹ️ Heads-up for users of Compose as a library: Up now runs its Create and
> Start phases as a single plan over a single daemon snapshot, for up -d
> (#14290) and interactive up (#14305), as scale, watch rebuilds and start
> already do (#14291, #14296). The CLI behaves as before. If you call
> api.Compose.Up from your own program: Up now validates its options first, with
> the same rules as the CLI flags: UpOptions.Validate() returns an
> *api.IncompatibleOptionsError (errors.Is(err, api.ErrIncompatibleOptions)) for
> Start.Wait combined with Start.Attach, and for a detached Up (no Start.Attach)
> combined with OnExit, ExitCodeFrom or Watch. Those combinations used to be
> silently ignored (#14306). Up works on the project it is given and ignores
> StartOptions.Project. The daemon is not observed again between the two phases:
> a container that exits after the plan is built is not started again, and one
> removed in between makes its start fail instead of being skipped. A planning
> error of the Start phase now fails before any container is created. A
> foreground Up now gives a use_api_socket service its
> /run/secrets/docker/config.json, as up -d does, and shows the output of
> pre_start hooks. The keyboard menu of an interactive up is no longer built by
> the library: set NavigationMenu: true and pass an implementation with
> compose.WithNavigationMenu(...), otherwise no menu is displayed and a warning
> says so (#14324). Other changes to the library surface in this release:
> DownOptions.Images is now an api.ImagePruneMode (untyped constants still
> compile, a string variable needs a conversion) and an invalid value is
> rejected before Down removes anything (#14149); compose.ServiceHash,
> compose.NetworkHash and compose.VolumeHash are no longer exported, the helpers
> having moved to an internal package (#14405); api.Compose is now assembled
> from six smaller interfaces, with the same method set (#14322);
> PushOptions.IgnoreMissing is added.

See https://github.com/docker/compose/releases/tag/v5.7.0

Not noting a breaking change as this does not affect the app itself, just the API users.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and
      other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core"
        functionality.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/582694
base-commit: 7ac01750e73c6a3ed43bb7d2bf65be223def3585
