From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] authentik,authentik-outposts: 2025.12.5 -> 2026.5.3, add updateScript
Date: Mon, 22 Jun 2026 14:11:59 +0000
Message-ID: <534259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534259
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is my next attempt of making the authentik build process more modular and adding an update-script. After some comments in #492436, I rewrote the script from bash to python, which makes it more user friendly and also includes more features. The PR also include the latest update to `2026.5.3`.

Changes from the current `2025.12.5` build:

- Move all derivations into a new scope.
  This makes the build more modular (see #334356) and is required by the update-script to build individual components. It also makes it easier to build and test each component in isolation.

- Remove the `website` build.
  After having some trouble with rebuilding the `website-deps` hashes, I looked into the official image build process in `lifecycle/container/Dockerfile` and realized, the `website` is never really used. The folder is copied into the `node-builder` step, but it is never read by another build step. This coincides with the fact, that every link I found in the admin view points to the official documentation subdomains like https://integrations.goauthentik.io. I have not checked since when the `website` was unused, but it could be a few versions back.

- Rename the `proxy` component to `server`.
  The Go part of the authentik service has been renamed to `authentik-server`. This follows the change and also avoids some name ambiguity with the `proxy` outpost.

- Remove `apiGoVendorHook`.
  The Go API bindings are no longer vendored, so this step isn't needed anymore.

- Build all language API clients from source.
  Technically, it would only be necessary to build the typescript client, as it is always source built by the official build process. But I also added a derivation for the Go and Rust bindings, because this makes it possible to patch the `schema.yml` and always build against the correct API.

- Add a `blueprints` component.
  This makes it easier to add custom blueprints to an authentik instance, either with `overrideScope` or by setting the `AUTHENTIK_BLUEPRINTS_DIR` to a custom `buleprints` build.

- Switch to `python314`.
  It's the upstream default and the service doesn't work properly otherwise.

- Add the new Rust server `core` build.
  With `2026.5`, authentik switched to a new rust based server, wich is responsible for request routing.

- Add an `updateScript`.
  The script makes it easier to rebuild and update the different dependency hashes. Since the first iteration in bash, the new python based script also allows to perform patch version updates and force recalculating all hashes.

- Add "layered" build helpers.
  All components are now build with composable builders. The process is heavily inspired by the Nix modular components layout:  https://github.com/NixOS/nixpkgs/blob/9c89d15a864edab2a2528e0ab8581b52095f6ef8/pkgs/tools/package-management/nix/modular/packaging/components.nix
  This makes it possible to define common build steps in a single position, while still being independent from the language/toolchain used to build the component.

I'm already running this authentik build for a while now and have not encountered any issues so far.

If anyone wants to test the new version, I have updated my [authentik demo gist](https://gist.github.com/B4dM4n/615c73b304b0a20c91deeba22445e778) with this branch.

Resolves #334356
Conflicts with #523484

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/534259
base-commit: 1b884e938a73dd94312352828102157f88ad8d38
