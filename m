From: "Daste745" <Daste745@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ss14-launcher: Add aarch64-darwin support
Date: Wed, 02 Dec 2026 22:52:34 +0000
Message-ID: <596841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596841
X-GitHub-Login: Daste745
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds support for `ss14-launcher` on `aarch64-darwin` hosts.

Linux-only runtime dependency split done by @Coca162. This was required to even build the package on `aarch64-darwin`.

I added the darwin-only `postInstall` block with two fixes:

[1] Copy the built MacOS bundle to `$out/Space Station 14.app`. This is required, since the launcher uses `open` on this directory directly. From launcher logs, when joining a game server:
```log
[22:49:02 DBG] Launch command: open [0] /nix/store/vhqwfkisa9hndk69b9334q1j52iwskfl-ss14-launcher-0.40.3/Space Station 14.app [... other args]
```
This needs to be a valid MacOS bundle, which is available in the build output at `PublishFiles/Space Station 14 Launcher.app/Contents/Resources/Space Station 14.app`.

[2] Symlink `$out/lib/SS14.Launcher` to `$out/Space Station 14.app/Contents/Resources/arm64/bin`. The main `$out/Space Station 14.app/Contents/MacOS/SS14` expects the main DLL to be at a certain location. From the `SS14` script (shortened):
```bash
BASEDIR=$(dirname "$0")
cd "$BASEDIR"
...
DOTNET_PATH="$DOTNET_ROOT/dotnet"
LOADER_PATH="../Resources/$(uname -m)/bin/SS14.Loader.dll"
...
exec "$DOTNET_PATH" "$LOADER_PATH" "$@"
```
This could probably be worked around in multiple different ways, so if you have any suggestions or preferences, please tell me. Maybe patching the client/launch script is better, but I didn't experiment with this.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/596841
base-commit: 16a3bb0f2e455e7cddace1c859e671359ae99ba4
