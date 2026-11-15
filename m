From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] ghc-9.14.x fixes
Date: Sun, 15 Nov 2026 12:06:10 +0000
Message-ID: <588569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588569
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These changes get a typical GHC 9.14 development environment building (`ghcWithHoogle` with cabal-install, cabal-plan, doctest, hpack, haskell-language-server, xmonad, xmobar, …). All overrides are in `configuration-ghc-9.14.x.nix`.

### Version bounds
- `cabal-plan`: jailbreak (`base <4.22`, `containers <0.8`)
- `glib`, `pango`: jailbreak (`containers <0.8`)
- `xmobar`: jailbreak (`base <4.22`)

### cabal-install 3.18
- Cabal 3.18.1.0 excludes process 1.6.26.1, which is the version that ships with GHC 9.14.1. Cabal 3.18 and the packages in the cabal-install closure that depend on process directly (echo, edit-distance, hooks-exe, open-browser) are now built against `process_1_6_30_0`. The test suites of hackage-security and cabal-install-solver are disabled because tasty would pull the bundled process back in, and mixing the two versions makes Cabal abort at configure time.
- cabal-install 3.18 needs semaphore-compat >= 2.0.1, while GHC 9.14 ships 1.0.0, so it now uses `semaphore-compat_2_0_1`.
- `haskell.packages.ghc914.cabal-install` is 3.18.1.0.

### haskell-language-server
- HLS keeps its Cabal 3.16.1.0 / cabal-install 3.16.1.0 pins. It links the `ghc` library and therefore the bundled process 1.6.26.1, so it can't share the process-1.6.30.0-based Cabal 3.18. I tested this: with Cabal 3.18, cabal-add and doctest-parallel fail with mixed process versions. A comment in the HLS overlay now explains this.
- Fixed a typo in a comment ("GHC 3.14" → "GHC 9.14").

### hoogle
- hoogle only uses the hackage-revdeps library, which works with the bundled Cabal. The hackage-revdeps executables depend on cabal-install 3.18 and would clash with optparse-applicative's process, so hoogle now gets a library-only hackage-revdeps. `hackage-revdeps` itself still doesn't build on 9.14.

### Marked broken / reduced
- `hlint`: marked broken. It needs ghc-lib-parser 9.12 (https://github.com/ndmitchell/hlint/issues/1672).
- `xmobar`: the `with_datezone` flag is disabled. timezone-series defines `FormatTime`/`ParseTime` instances, which time 1.15 no longer allows because it hides `Data.Time.Format.Internal` (https://github.com/haskell/time/issues/297, https://github.com/ygale/timezone-series/issues/41). On 9.14, xmobar therefore doesn't have the DateZone plugin.

### Testing
- `nix-build -A haskell.packages.ghc914.{cabal-install,Cabal_3_18_1_0,hoogle,xmobar,cabal-plan,glib,pango}`
- A `ghcWithHoogle` environment with the packages listed above builds on x86_64-linux. `cabal --version` reports cabal-install 3.18.1.0, built with Cabal 3.18.1.0.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/588569
base-commit: d5da21aeb076a53a0475d29de10170f887fb8478
