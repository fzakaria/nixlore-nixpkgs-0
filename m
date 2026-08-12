From: "clement-songis" <clement-songis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/jellyfin: no way to install plugins declaratively
Date: Wed, 12 Aug 2026 16:40:48 +0000
Message-ID: <551935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/551935
X-GitHub-Login: clement-songis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Problem

`services.jellyfin` has no way to install a plugin. The only supported route is
Jellyfin's own dashboard, which downloads into `dataDir/plugins` at runtime.
That state is invisible to the configuration, is not reproduced on a fresh
deployment, and silently changes under `autoUpdate`.

This matters more since 10.9, which moved functionality out of the server and
into plugins. DLNA is the clearest case: it used to be part of the core, and a
NixOS user upgrading past 10.9 has no declarative way to get it back.

### Current state

- `services.jellyfin` has no `plugins` option — compare `services.cockpit.plugins`.
- No Jellyfin plugin is packaged in nixpkgs. The only attempt I could find is
  `shokofin` (#480118), a draft since January.
- There is no `buildJellyfinPlugin` helper, so every plugin would otherwise
  repeat the same `buildDotnetModule` boilerplate plus a hand-written
  `meta.json`.

### One thing worth knowing before implementing

Symlinking a plugin directory from the store does not work, and fails loudly:
`PluginManager.CreatePluginInstance` rewrites `meta.json` while loading a
plugin, and `File.WriteAllText` on a read-only path throws an
`UnauthorizedAccessException` which aborts the whole server startup rather than
skipping that one plugin.

Worse, the manifest is rewritten *precisely* when it is correct — the guard in
`CreatePluginInstance` reads:

```csharp
if (string.Equals(manifest.Version, pluginStr, StringComparison.Ordinal)
    || !manifest.Id.Equals(instance.Id))
```

so a shipped manifest whose version matches the assembly always triggers the
write. Any implementation has to keep `meta.json` writable.

### Prior art

[nixflix](https://github.com/kiriwalawren/nixflix) already solves this
out-of-tree, with a `buildJellyfinPlugin` and a `nixflix.jellyfin.plugins`
option keyed on the names in Jellyfin's repository manifest. It is MPL-2.0, so
its code cannot be lifted into nixpkgs, but it is a useful reference for the
shape of the option.

### Proposal

- `services.jellyfin.plugins`, a list of packages providing plugin directories
  under `lib/jellyfin/plugins/`.
- Package the plugins that were part of the server before 10.9, starting with
  DLNA.
- If several plugins land, factor the shared `buildDotnetModule` +  manifest
  plumbing into a `buildJellyfinPlugin` helper.

I have both of the first two working and covered by the NixOS test; PRs to
follow. Happy to redirect if maintainers would rather see a different shape —
in particular whether the manifest should be generated from `build.yaml` rather
than restated in Nix.

### Notify maintainers

@minijackson @fsnkty

---
GitHub: https://github.com/NixOS/nixpkgs/issues/551935
