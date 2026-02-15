From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] authentik,authentik-outposts: 2025.10.1 -> 2025.12.4
Date: Sun, 15 Feb 2026 14:43:10 +0000
Message-ID: <490694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490694
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because the shipped `schema.yml` might not match the released API Go/TypeScript bindings (see https://github.com/goauthentik/authentik/issues/19878#issuecomment-3836884640), we now build the bindings our self.

The TypeScript bindings (`client-ts`) are only used internally, so they are just copied into the build process.

Because the Go bindings are also used in the outposts builds, I added a `apiGoVendorHook` hook, which patches the vendor folder with newly build bindings. The bindings aren't added to the `goModules` of `proxy`, because we can't guarantee the output of `client-go` doesn't change, which would invalidate the hash. This could happen for example, when the `openapi-generator-cli` version changes.

I also added a small patch, which removes the "only allow upload if the data directory is a mountpoint" check. This check is fine when the program is running in a Docker container, but prohibits uploads if run as a Systemd service.

With version `2025.12`, the default media storage location has changed (https://docs.goauthentik.io/releases/2025.12/#storage-mount-changes). This path was previously patched to be `/var/lib/authentik/media` in the default configuration. We could patch the new data location to `/var/lib/authentik`, which would be compatible with the previous behavior, but we would need to patch this in three location at the moment and locations could change with any update. It's probably best to remove this patch (as others also noted in #485210) and keep the upstream default of `./data`. This will be a breaking change for users who, but it only affects image loading and nothing functional (the same effect as the upstream update).

If users want to keep using the `/var/lib/authentik/media` directory, the would need to set
`AUTHENTIK_STORAGE__MEDIA__FILE__PATH = "/var/lib/authentik";` (because `<basedir>/media` is the base for media files).

Superseeds #485210

## Things done

- Tested service startup with `nix run git+https://gist.github.com/615c73b304b0a20c91deeba22445e778.git`
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/490694
base-commit: 7b7c174d40e9b493efca98b8495daef01e83e424
