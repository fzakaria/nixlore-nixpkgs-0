From: "clement-songis" <clement-songis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] nixos/jellyfin: add plugins option
Date: Wed, 12 Aug 2026 16:41:34 +0000
Message-ID: <551938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551938
X-GitHub-Login: clement-songis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `services.jellyfin.plugins`, closing the gap described in #551935.

**Depends on #551937** — the branch contains its commits, because the NixOS test
needs a packaged plugin to load. Review the top commit only; rebase once the
package lands.

Plugin assemblies are symlinked from the store, but `meta.json` is copied. That
is not a stylistic choice: `PluginManager.CreatePluginInstance` rewrites the
manifest while instantiating a plugin, and `File.WriteAllText` on a store path
throws an `UnauthorizedAccessException` that aborts the whole server startup
rather than skipping the plugin. The first version of this PR symlinked the
directory wholesale and the NixOS test caught it as `[FTL] Main: Error while
starting server`.

The rewrite is also unavoidable, since the guard reads:

```csharp
if (string.Equals(manifest.Version, pluginStr, StringComparison.Ordinal)
    || !manifest.Id.Equals(instance.Id))
```

i.e. it fires precisely when the shipped manifest is correct.

Directories created by the module carry a `.nix-jellyfin-plugin` marker, so a
plugin removed from the configuration is cleaned up on the next start while a
plugin installed from Jellyfin's catalogue is left alone. The test covers both.

### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

### Notify maintainers

@minijackson @fsnkty

---
GitHub: https://github.com/NixOS/nixpkgs/pull/551938
base-commit: a4b4cd54843d4e3af7ea2eacadcc78549dfe0cff
