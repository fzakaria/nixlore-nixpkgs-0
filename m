From: "shahzadp" <shahzadp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dotnetCorePackages.fetchNupkg: add libxcursor to Avalonia.X11 runtime deps
Date: Thu, 22 Oct 2026 23:10:35 +0000
Message-ID: <577560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577560
X-GitHub-Login: shahzadp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Applications using Avalonia through the `Avalonia.X11` NuGet package fall back
to the legacy X11 core font cursor instead of following the system cursor
theme. Avalonia's X11 backend needs `libXcursor` for this, but the
`Avalonia.X11` override only adds `libice`, `libsm` and `libx11` to
`dotnetRuntimeDeps`.

Add `libxcursor` to the same setup hook. Applications using the NuGet package
then get it automatically instead of having to add `libxcursor` to their own
`runtimeDeps` (as `ryubing` currently does).

Fixes #577413.

Maintainers mentioned in the issue: @NixOS/dotnet, @mdarocha, @corngood.

### Verification

Built the `Avalonia.X11` NuGet package (version
`11.3.12-cibuild0004211-alpha`, taken from PixiEditor's `deps.json`) with:

```console
$ nix build --impure -f /tmp/avalonia-test.nix -o /tmp/avalonia-x11
$ cat /tmp/avalonia-x11/nix-support/setup-hook
prependToVar dotnetRuntimeDeps \
  "/nix/store/...-libice-1.1.2" \
  "/nix/store/...-libsm-1.2.6" \
  "/nix/store/...-libx11-1.8.14" \
  "/nix/store/...-libxcursor-1.2.3"
```

Sourcing the generated hook into an empty `dotnetRuntimeDeps` array yields all
four libraries, including `libxcursor`. `buildDotnetModule` consumes this
variable when it wraps the application, so the library is added to the
application's `LD_LIBRARY_PATH`.

End-to-end check with OpenUtau, which uses `Avalonia.X11` but does not list
`libxcursor` in its own `runtimeDeps`.

Before (master, without this change; fetched from `cache.nixos.org`):

```console
$ nix build --no-link .#openutau
/nix/store/9qvyyz6fhvarbwl1l3z2p0mw9f4n76hq-OpenUtau-0.1.565
$ grep -c libxcursor .../bin/OpenUtau
0
```

After (this branch):

```console
$ nix build --no-link .#openutau
/nix/store/7pw5s9sdk5ri5lqxgwfj483bx3pi40m0-OpenUtau-0.1.565
$ grep -n libxcursor .../bin/OpenUtau
24:if [[ $LD_LIBRARY_PATH != *':''/nix/store/...-libxcursor-1.2.3/lib'':'* ]]; then
25:    LD_LIBRARY_PATH=$LD_LIBRARY_PATH'/nix/store/...-libxcursor-1.2.3/lib'
```

I also ran both wrappers under WSLg/X11 with `strace`, a custom cursor theme
(`XCURSOR_THEME=Adwaita`, `XCURSOR_PATH=.../adwaita-icon-theme/share/icons`),
and `xdotool` to move the pointer over the OpenUtau window.

Before, every `libXcursor.so.1` lookup fails:

```text
openat(.../libXcursor.so.1) = -1 ENOENT
# no Adwaita cursor files opened
```

After, the fixed wrapper loads the library and opens the theme cursors:

```text
openat(.../libxcursor-1.2.3/lib/libXcursor.so.1) = 139
openat(.../Adwaita/cursors/left_ptr) = 139
openat(.../Adwaita/cursors/watch) = 180
openat(.../Adwaita/cursors/xterm) = 194
```

`xdotool search --name OpenUtau` found the running window, so this is a live GUI
process, not just a wrapper inspection. The unfixed app cannot find
`libXcursor` and never opens a theme cursor; the fixed app does both. I did not
take a screenshot of the cursor itself, but the file-access trace is the runtime
path that produces the themed cursor.

I did not run `nixpkgs-review` because the change affects every package that
uses `Avalonia.X11`, which would trigger a large rebuild. The NuGet package,
the generated hook, and one real consumer (OpenUtau) were built and checked
directly.

OpenUtau resolves `Avalonia.X11` 11.2.4 in its `deps.json`, while the standalone
check above used 11.3.12. This shows the fix reaches real consumers across the
Avalonia versions currently in nixpkgs.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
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
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

## AI assistance

This change was prepared with OpenCode (DeepSeek V4.1 Flash Free) and reviewed
and tested by the author. The commit contains the required
`Assisted-by: OpenCode (DeepSeek V4.1 Flash Free)` trailer.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/577560
base-commit: 9033d67ba134079df1997df31335432e79e814a2
