From: "MBanucu" <MBanucu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: opencode: drop libxcb from the wrapper once OpenTUI no longer loads it
Date: Tue, 08 Dec 2026 12:01:24 +0000
Message-ID: <599209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599209
X-GitHub-Login: MBanucu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`opencode` carries `libxcb` in its wrapper's `LD_LIBRARY_PATH` because OpenTUI's X11 clipboard fallback loaded it (#595482, merged 2026-12-02). Upstream is removing that need entirely, so this tracks dropping the dependency once the bump makes it dead weight.

**Trigger condition — both must hold:**

- [ ] `@opentui/core` publishes a release after anomalyco/opentui#2224 (`edb2755d`, merged 2026-12-08), which speaks the X11 core protocol in Zig and no longer loads libxcb at all.
- [ ] `opencode` bumps to a version pinning that release. It pins `@opentui/core` exactly, so this is visible in `package.json` / `bun.lock`; 2.4.5 and current `dev` both still pin 0.9.13.

Then, in `pkgs/by-name/op/opencode/package.nix`, drop `libxcb` from the `lib.makeLibraryPath` list and from the package's dependency list, and re-run `nixpkgs-review`.

**Status at the time of writing: not yet.** The newest published `@opentui/core` is 0.9.17 (2026-12-07), five commits behind `edb2755d`, and opencode still bundles 0.9.13, which does need the library reachable on the loader path. Removing `libxcb` before that regresses the clipboard on Nix systems, so there is nothing to do until the bump lands.

Refs: #595482, anomalyco/opentui#2224, anomalyco/opentui#2219.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599209
