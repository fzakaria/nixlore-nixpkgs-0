From: "Clara Engler" <cve@cve.cx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] halloy: Enable Tor support
Date: Wed, 25 Nov 2026 14:40:39 +0000
Message-ID: <593105.patch.2b70b9aedf9a@nixpkgs.nixlore.dev>
In-Reply-To: <593105@nixpkgs.nixlore.dev>
References: <593105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593105/commits/2b70b9aedf9ad37dd7da610a968de5ddad72dff7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds a new parameter to the halloy derivation called
`withTor`, which is enabled by default and builds Halloy with it's
built-in Tor integration realized using Arti.  Halloy has been
supporting this for about two years now and is to my knowledge the only
IRC client that natively supports a Tor proxy without the need for a
SOCKS5/HTTP proxy setup.

See also: https://halloy.chat/configuration/proxy#tor

(cherry picked from commit fcf2a956afe4e05febcf227244622dd8f788e892)
---
 doc/release-notes/rl-2611.section.md |  2 ++
 pkgs/by-name/ha/halloy/package.nix   | 10 ++++++++++
 2 files changed, 12 insertions(+)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 1905253bf422..59c0a3e771f6 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -186,6 +186,8 @@
 
 - `python3Packages.tensorflow-build` and `libtensorflow` have been removed, as they had been broken for years. Use `python3Packages.tensorflow` (`tensorflow-bin`) instead. The `withTensorflow` options of `ffmpeg` and `snips-sh` have been removed accordingly.
 
+- `halloy` now builds with Tor proxy support by default using Arti, which can be disabled by overriding `withTor` with `false`.
+
 - `postgresqlPackages.anonymizer` has been updated from 2.4.1 to 3.2.2. The extension must be dropped and recreated, and masking no longer runs as a superuser. See the [upgrade notes](https://postgresql-anonymizer.readthedocs.io/en/stable/UPGRADE/) for details. `pg-dump-anon` has been removed as it was removed upstream. Use `pg_dump` with a masked role instead.
 
 - `landrun` was updated to `0.1.17`, which included breaking changes, reference the [breaking changes](https://github.com/Zouuup/landrun/releases/tag/v0.1.17) section in the `landrun` release notes.
diff --git a/pkgs/by-name/ha/halloy/package.nix b/pkgs/by-name/ha/halloy/package.nix
index cb8da689d8d4..dbea6f7c9543 100644
--- a/pkgs/by-name/ha/halloy/package.nix
+++ b/pkgs/by-name/ha/halloy/package.nix
@@ -18,6 +18,11 @@
   libx11,
   libxcb,
   alsa-lib,
+  zstd,
+
+  # Halloy comes with native support for a Tor proxy using Arti
+  # https://halloy.chat/configuration/proxy#tor
+  withTor ? true,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -33,6 +38,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-S/6JHaAbT6aylj9qx40YEiMpN7Am8RFy2EpoYkbaWl4=";
 
+  buildFeatures = lib.optional withTor "tor";
+
   nativeBuildInputs = [
     copyDesktopItems
     makeBinaryWrapper
@@ -52,6 +59,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libxcursor
     libxi
     libxcb
+  ]
+  ++ lib.optionals withTor [
+    zstd
   ];
 
   desktopItems = [
