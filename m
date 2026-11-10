From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] sweethome3d: migrate to by-name, remove upsell, fix wrapper and desktop integration
Date: Tue, 10 Nov 2026 21:26:47 +0000
Message-ID: <586416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586416
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This `sweethome3d` package was the first one that I ever tried and failed to move to by-name. Now, I think I conquered it. I moved `sweethome3d` to `pkgs/by-name` and updated the library editors. While using 7.6.1 on GNOME under XWayland, I also found and fixed a run of problems.

`by-name` packages must be derivations (thanks Silvan!), so I split up the `sweethome3d` attrset:

| Old | New |
|---|---|
| `sweethome3d.application` | `sweethome3d` |
| `sweethome3d.furniture-editor` | `sweethome3d-furniture-editor` |
| `sweethome3d.textures-editor` | `sweethome3d-textures-editor` |

I made the old paths throw with a rename message when `allowAliases` is on. Nothing in the tree referenced them, and I didn't find anything on GitHub Code Search that did either.

I followed the same pattern as earlier PRs, which throw from `passthru` attributes gated on `config.allowAliases`:

- NixOS/nixpkgs#512484 
   - This PR moved `plover` to by-name, turning the old `plover.{dev,stable}` set into a derivation whose `passthru` throws for the old names.
- NixOS/nixpkgs#477412 
   - This PR made `glslang.spirv-tools` and `glslang.spirv-headers` throw after removing those `passthru` packages.

## Changes

- I removed the SourceForge upsell and telemetry tracking. 7.6.1 added `com.sm.sweethome3d.sourceforge`, which downloads a remote config from Firebase at every launch. That config currently turns on a full-screen onboarding for new users, whose last slide advertises the paid version, plus a "Full version" toolbar button. It can also force the onboarding on every user at every launch. I patched it out.

- I made Java2D's OpenGL pipeline opt-in. Under XWayland it stops repainting the window: menus stay drawn after closing, submenus never appear, and the furniture catalog stays blank. Upstream's Linux launcher doesn't enable it either.

- I fixed the wrapper's arguments. `-cp Furniture.jar:Textures.jar:Help.jar -d64` came after `-jar`, so Java passed them to Sweet Home 3D as arguments, and `sweethome3d home.sh3d` opened an empty home. Those three jars are already merged into the main jar, so I stopped building and installing them, which shrinks the output from 115M to 76M.

- I improved desktop integration on GNOME.
  - The desktop entry now runs `sweethome3d %f`.
  - It declares `application/x-sweet-home-3d`, the same type name as the Flathub package, and I added a shared-mime-info definition for `*.sh3d`.
  - I set `StartupWMClass` so GNOME matches the window with its launcher.
  - I took the icons from the source at 32–512 px. The 32 and 48 px PNGs used to be downloaded from SourceForge's CVS web viewer, which no longer exists.

- I updated `sweethome3d-furniture-editor` from 1.28 to 2.2 and spruced up its desktop item.

- I updated `sweethome3d-textures-editor` from 1.7 to 2.1 and did the same sprucing.


## Testing

I built on x86_64-linux and used the packages on GNOME (Wayland, apps running under XWayland). I haven't tested darwin.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/586416
base-commit: dba22625f117ca6260546ff691ed5ba1e538b2f9
