From: "jonscoresby" <37129900+jonscoresby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fulcrum: 1.12.0.1 -> 2.1.0
Date: Sun, 03 May 2026 04:49:31 +0000
Message-ID: <516032.patch.3ec4b8f09e95@nixpkgs.nixlore.dev>
In-Reply-To: <516032@nixpkgs.nixlore.dev>
References: <516032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516032/commits/3ec4b8f09e95093fd41e0098892e75e2ca178d88
X-GitHub-Login: jonscoresby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../doc/manual/release-notes/rl-2605.section.md |  2 ++
 pkgs/by-name/fu/fulcrum/package.nix             | 17 +++++++++++------
 2 files changed, 13 insertions(+), 6 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index 2d66fdf80155..0eeed492edb3 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -173,6 +173,8 @@
 
 - `services.home-assistant.config.lovelace.mode` has been renamed to `lovelace.dashboards` and `lovelace.resource_mode` to match the [configuration format](https://www.home-assistant.io/dashboards/dashboards/) required by Home Assistant 2026.8. Users who explicitly set `lovelace.mode` should remove it; the module generates the correct entries automatically.
 
+- `fulcrum` has been updated to 2.x. If run against an existing v1.x database without the `--db-upgrade` flag it refuses to start; the upgrade takes around an hour on Bitcoin mainnet.
+
 - `opentrack`, `slushload`, `synthesia`, `vtfedit`, `winbox`, `wineasio`, and `yabridge` use wineWow64Packages instead of wineWowPackages as wine versions >= 11.0 have deprecated wineWowPackages. As such, the prefixes for these packages are NOT backwards compatible and need to be regenerated with potential for data loss.
 
 - []{#sec-release-26.05-incompatibilities-profiles-hardened-removed} `profiles/hardened` has been removed, because:
diff --git a/pkgs/by-name/fu/fulcrum/package.nix b/pkgs/by-name/fu/fulcrum/package.nix
index 1bfafa575639..e01961275487 100644
--- a/pkgs/by-name/fu/fulcrum/package.nix
+++ b/pkgs/by-name/fu/fulcrum/package.nix
@@ -4,21 +4,22 @@
   fetchFromGitHub,
   pkg-config,
   python3,
-  rocksdb_7_10,
+  rocksdb_9_10,
   zeromq,
-  nix-update-script,
   libsForQt5,
+  nix-update-script,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fulcrum";
-  version = "1.12.0.1";
+  version = "2.1.0";
 
   src = fetchFromGitHub {
     owner = "cculianu";
     repo = "Fulcrum";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/RlvbZ6/f0Jxj6oCeHjGWqlktvtNUNczOXi2/wYw2LQ=";
+    hash = "sha256-5DsZcnmqO8ZuD3+H/1lkfBrKeGq7efAjji0JDXTPQ1M=";
   };
 
   nativeBuildInputs = [
@@ -29,13 +30,16 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     python3
     libsForQt5.qtbase
-    rocksdb_7_10
+    rocksdb_9_10
     zeromq
   ];
 
   dontWrapQtApps = true; # no GUI
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
+  };
 
   meta = {
     description = "Fast & nimble SPV server for Bitcoin Cash & Bitcoin BTC";
@@ -43,5 +47,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ prusnak ];
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.unix;
+    mainProgram = "Fulcrum";
   };
 })
