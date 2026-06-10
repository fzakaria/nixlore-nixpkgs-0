From: "quinyx-max" <quinyx-max@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_firezone-gui-client_1.5.1_=E2=86=92_1.5.13?=
Date: Wed, 10 Jun 2026 10:02:30 +0000
Message-ID: <530295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530295
X-GitHub-Login: quinyx-max
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Package name

firezone-gui-client

### Upstream version

1.5.13

### Nixpkgs version

1.5.1

### Changelog

https://github.com/firezone/firezone/releases/tag/gui-client-1.5.13

### Additional context

This is not a clean version bump — `firezone-gui-client` 1.5.x introduces three NixOS-specific breakages that all need handling in the same PR, otherwise the GUI builds but is unusable (tray shows **"The Firezone Tunnel service is not responding"** and the daemon rejects every IPC connection).

### Build changes (1.5.1 → 1.5.13)

1. **pnpm 9 → 10.** `rust/gui-client/pnpm-workspace.yaml` gained an `allowBuilds:` field that only `pnpm_10` understands. With `pnpm_9` the deps fetch fails:
   ```
   ERROR  packages field missing or empty
   ```
2. **flowbite-react build step changed.** The current `buildPhase` runs `flowbite-react … patch`, but that subcommand was removed upstream; the class list is now produced by the `build` subcommand (upstream runs it via `postinstall`):
   ```
   Unknown command: patch
   ```
3. New `cargoHash` / pnpm-deps `hash` / `src` hash, as expected for any bump.

### Runtime breakage — new IPC peer verification (the important part)

1.5.x added per-connection peer authentication in `rust/gui-client/src-tauri/src/ipc/unix/peer_check/linux.rs` (did not exist in 1.5.1). The tunnel daemon resolves the connecting GUI's `/proc/<pid>/exe` and compares it against an allowlist. Two things break this on NixOS:

**a) Module is missing `CAP_SYS_PTRACE`.** The daemon runs as root, the GUI as the user (different uid), so the kernel `ptrace_may_access` check on `/proc/<pid>/exe` needs `CAP_SYS_PTRACE`. `nixos/modules/services/networking/firezone/gui-client.nix` sets `CapabilityBoundingSet = [ "CAP_NET_ADMIN" ]`, which strips it even from root:
```
Rejected an IPC connection: Couldn't readlink /proc/<pid>/exe:
No such file or directory (os error 2) uid=1000 gid=100
```
Upstream's own unit (`rust/gui-client/src-tauri/linux_package/firezone-client-tunnel.service`) grants it:
```
CapabilityBoundingSet=CAP_CHOWN CAP_NET_ADMIN CAP_SYS_PTRACE
```
**b) Allowlisted GUI path is hardcoded to `/usr/bin/firezone-client-gui`.** Once the cap is granted, the next rejection is a path mismatch — on NixOS the GUI lives in the store and `wrapGAppsHook3` renames the real ELF to `.firezone-client-gui-wrapped` (what `/proc/<pid>/exe` resolves to):
```
Rejected an IPC connection: Peer's executable
`/nix/store/<hash>-firezone-gui-client-1.5.13/bin/.firezone-client-gui-wrapped`
does not match the expected GUI binary `/usr/bin/firezone-client-gui`
```
`AllowedPeer::firezone_gui_client()` in `peer_check/linux.rs` is a compile-time constant `PathBuf::from("/usr/bin/firezone-client-gui")`.

### Pre-existing packaging bug (independent of the version bump)

The current `package.nix` symlinks the built frontend onto the dist dir:
```nix
ln -s ${frontend} gui-client/dist
```
But the repo ships a tracked `gui-client/dist/.gitkeep`, so `dist/` already exists as a directory. The symlink therefore lands **inside** it (`dist/<store-name>/`), and tauri embeds every asset keyed by that nested store path:
```
<store-path>/firezone-gui-client-frontend/index.html
<store-path>/firezone-gui-client-frontend/assets/index-*.js
```
instead of the expected bare `index.html` / `assets/index-*.js`. At runtime the webview's asset resolver (and even its `index.html` fallback in `tauri`'s `get_asset`) misses, so any window renders a transparent box with:
```
asset not found: general-settings
```
The main window happens to start minimized so it's not obvious, but **the settings and about pages are broken on 1.5.1 today** for the same reason. Fix — copy the frontend's contents into `dist/` rather than symlinking:
```nix
rm -rf gui-client/dist
cp -r ${frontend} gui-client/dist
chmod -R u+w gui-client/dist
```
### Suggested fixes (all required)

- **Module** (`gui-client.nix`): add `CAP_SYS_PTRACE` to `AmbientCapabilities` and `CapabilityBoundingSet` (and `CAP_CHOWN`, to match upstream's unit).
- **Package** (`package.nix`): patch the compile-time allowlist path to the wrapped store binary:
  ```nix
  substituteInPlace gui-client/src-tauri/src/ipc/unix/peer_check/linux.rs \
    --replace-fail '/usr/bin/firezone-client-gui' \
      "${placeholder "out"}/bin/.firezone-client-gui-wrapped"
  ```
  This is first-party source, so it does **not** change `cargoHash`.

Verified locally: with all of the above, 1.5.13 builds and the GUI connects to the tunnel. Either IPC fix alone is insufficient — the connection is still rejected.

---

*Disclosure (per the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy)): this report was drafted with AI assistance (Claude). The findings were independently verified — I built 1.5.13 from the patched recipe, inspected the `firezone-tunnel-service` journal for the rejection messages, and read the upstream `ipc/unix/peer_check/linux.rs` and `tauri` 2.11.1 asset-resolver (`get_asset`) source to confirm each root cause. Reviewed before filing.*

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/530295
