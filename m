From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hockeypuck-web: move to hockeypuck.passthru.web
Date: Tue, 17 Nov 2026 17:12:57 +0000
Message-ID: <589585.patch.50bc1eb7cf4d@nixpkgs.nixlore.dev>
In-Reply-To: <589585@nixpkgs.nixlore.dev>
References: <589585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589585/commits/50bc1eb7cf4d3e8f774161932bdb58e5dbb45c6f
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Ethan Carter Edwards <ethan@ethancedwards.com>
Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../modules/services/security/hockeypuck.nix  | 20 +++++-----
 pkgs/by-name/ho/hockeypuck-web/package.nix    | 31 ----------------
 pkgs/by-name/ho/hockeypuck/package.nix        | 14 +++++--
 pkgs/by-name/ho/hockeypuck/web.nix            | 37 +++++++++++++++++++
 pkgs/top-level/aliases.nix                    |  1 +
 5 files changed, 59 insertions(+), 44 deletions(-)
 delete mode 100644 pkgs/by-name/ho/hockeypuck-web/package.nix
 create mode 100644 pkgs/by-name/ho/hockeypuck/web.nix

diff --git a/nixos/modules/services/security/hockeypuck.nix b/nixos/modules/services/security/hockeypuck.nix
index b021eac7d463..2318db8edd59 100644
--- a/nixos/modules/services/security/hockeypuck.nix
+++ b/nixos/modules/services/security/hockeypuck.nix
@@ -15,6 +15,8 @@ in
   options.services.hockeypuck = {
     enable = lib.mkEnableOption "Hockeypuck OpenPGP Key Server";
 
+    package = lib.mkPackageOption pkgs "hockeypuck" { };
+
     port = lib.mkOption {
       default = 11371;
       type = lib.types.port;
@@ -29,10 +31,10 @@ in
           hockeypuck = {
             loglevel = "INFO";
             logfile = "/var/log/hockeypuck/hockeypuck.log";
-            indexTemplate = "''${pkgs.hockeypuck-web}/share/templates/index.html.tmpl";
-            vindexTemplate = "''${pkgs.hockeypuck-web}/share/templates/index.html.tmpl";
-            statsTemplate = "''${pkgs.hockeypuck-web}/share/templates/stats.html.tmpl";
-            webroot = "''${pkgs.hockeypuck-web}/share/webroot";
+            indexTemplate = "''${cfg.package.passthru.web}/share/templates/index.html.tmpl";
+            vindexTemplate = "''${cfg.package.passthru.web}/share/templates/index.html.tmpl";
+            statsTemplate = "''${cfg.package.passthru.web}/share/templates/stats.html.tmpl";
+            webroot = "''${cfg.package.passthru.web}/share/webroot";
 
             hkp.bind = ":''${toString cfg.port}";
 
@@ -73,10 +75,10 @@ in
     services.hockeypuck.settings.hockeypuck = {
       loglevel = lib.mkDefault "INFO";
       logfile = "/var/log/hockeypuck/hockeypuck.log";
-      indexTemplate = "${pkgs.hockeypuck-web}/share/templates/index.html.tmpl";
-      vindexTemplate = "${pkgs.hockeypuck-web}/share/templates/index.html.tmpl";
-      statsTemplate = "${pkgs.hockeypuck-web}/share/templates/stats.html.tmpl";
-      webroot = "${pkgs.hockeypuck-web}/share/webroot";
+      indexTemplate = "${cfg.package.passthru.web}/share/templates/index.html.tmpl";
+      vindexTemplate = "${cfg.package.passthru.web}/share/templates/index.html.tmpl";
+      statsTemplate = "${cfg.package.passthru.web}/share/templates/stats.html.tmpl";
+      webroot = "${cfg.package.passthru.web}/share/webroot";
 
       hkp.bind = ":${toString cfg.port}";
 
@@ -103,7 +105,7 @@ in
       serviceConfig = {
         WorkingDirectory = "/var/lib/hockeypuck";
         User = "hockeypuck";
-        ExecStart = "${pkgs.hockeypuck}/bin/hockeypuck -config ${settingsFormat.generate "config.toml" cfg.settings}";
+        ExecStart = "${lib.getExe cfg.package} -config ${settingsFormat.generate "config.toml" cfg.settings}";
         Restart = "always";
         RestartSec = "5s";
         LogsDirectory = "hockeypuck";
diff --git a/pkgs/by-name/ho/hockeypuck-web/package.nix b/pkgs/by-name/ho/hockeypuck-web/package.nix
deleted file mode 100644
index 7e2abda87e2f..000000000000
--- a/pkgs/by-name/ho/hockeypuck-web/package.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  stdenv,
-  lib,
-  hockeypuck,
-  nixosTests,
-}:
-
-stdenv.mkDerivation {
-  pname = "hockeypuck-web";
-
-  inherit (hockeypuck) version src;
-
-  dontBuild = true; # We should just copy the web templates
-
-  installPhase = ''
-    mkdir -p $out/share/
-
-    cp -vr contrib/webroot $out/share/
-    cp -vr contrib/templates $out/share/
-  '';
-
-  passthru.tests = nixosTests.hockeypuck;
-
-  meta = {
-    description = "OpenPGP Key Server web resources";
-    homepage = "https://github.com/hockeypuck/hockeypuck";
-    license = lib.licenses.gpl3Plus;
-    maintainers = [ ];
-    teams = with lib.teams; [ ngi ];
-  };
-}
diff --git a/pkgs/by-name/ho/hockeypuck/package.nix b/pkgs/by-name/ho/hockeypuck/package.nix
index 1edab9efc1c6..4d6fbb510372 100644
--- a/pkgs/by-name/ho/hockeypuck/package.nix
+++ b/pkgs/by-name/ho/hockeypuck/package.nix
@@ -3,6 +3,8 @@
   buildGoModule,
   fetchFromGitHub,
   nixosTests,
+  callPackage,
+  web ? callPackage ./web.nix { },
 }:
 
 buildGoModule (finalAttrs: {
@@ -12,21 +14,25 @@ buildGoModule (finalAttrs: {
   src = fetchFromGitHub {
     owner = "hockeypuck";
     repo = "hockeypuck";
-    rev = finalAttrs.version;
-    sha256 = "sha256-y1SoAgehsMdhb0dnLtTsZnzTbqE1L1v26Nzh0GLJyKI=";
+    tag = finalAttrs.version;
+    hash = "sha256-y1SoAgehsMdhb0dnLtTsZnzTbqE1L1v26Nzh0GLJyKI=";
   };
 
   modRoot = "src/hockeypuck/";
   vendorHash = null;
   doCheck = false; # Uses networking for tests
 
-  passthru.tests = nixosTests.hockeypuck;
+  passthru = {
+    tests = nixosTests.hockeypuck;
+    inherit web;
+  };
 
   meta = {
+    changelog = "https://github.com/hockeypuck/hockeypuck/releases/tag/${finalAttrs.src.tag}";
     description = "OpenPGP Key Server";
     homepage = "https://github.com/hockeypuck/hockeypuck";
     license = lib.licenses.agpl3Plus;
-    maintainers = [ ];
+    mainProgram = "hockeypuck";
     teams = with lib.teams; [ ngi ];
   };
 })
diff --git a/pkgs/by-name/ho/hockeypuck/web.nix b/pkgs/by-name/ho/hockeypuck/web.nix
new file mode 100644
index 000000000000..0c57375be3c9
--- /dev/null
+++ b/pkgs/by-name/ho/hockeypuck/web.nix
@@ -0,0 +1,37 @@
+{
+  stdenv,
+  lib,
+  hockeypuck,
+}:
+
+stdenv.mkDerivation {
+  pname = "hockeypuck-web";
+  inherit (hockeypuck) version src;
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  dontBuild = true; # We should just copy the web templates
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/
+
+    cp -vr contrib/webroot $out/share/
+    cp -vr contrib/templates $out/share/
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    inherit (hockeypuck.passthru) tests;
+  };
+
+  meta = {
+    description = "OpenPGP Key Server web resources";
+    homepage = "https://github.com/hockeypuck/hockeypuck";
+    license = lib.licenses.gpl3Plus;
+    inherit (hockeypuck.meta) teams;
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 47818725c470..ba14c39834ed 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1251,6 +1251,7 @@ mapAliases {
   hiPrio = warnAlias "'hiPrio' has been removed from pkgs, use `lib.hiPrio` instead" lib.hiPrio; # Added 2025-10-30
   hiraeth = throw "hiraeth has been removed due to being unmaintained upstream";
   hobbes = throw "hobbes has been removed, as it does not build with supported LLVM versions"; # Added 2025-08-20
+  hockeypuck-web = warnAlias "'hockeypuck-web' has been renamed to 'hockeypuck.web'"; # Added 2026-11-27
   honk = throw "'honk' has been removed due to lack of maintenance upstream, and repository is now no longer existing"; # Added 2026-04-16
   hop = throw "'hop' has been removed due to lack of maintenance"; # Added 2025-11-08
   hors = throw "'hors' has been removed due to being unmaintained upstream"; # Added 2026-05-04
