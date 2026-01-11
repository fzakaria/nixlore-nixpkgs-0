From: =?utf-8?q?Ren=C3=A9_Neumann?= <necoro@necoro.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dokuwiki: add `extraConfigs` to combine
Date: Sun, 11 Jan 2026 22:47:36 +0000
Message-ID: <479174.patch.9ba60724e1bf@nixpkgs.nixlore.dev>
In-Reply-To: <479174@nixpkgs.nixlore.dev>
References: <479174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479174/commits/9ba60724e1bfeee2b0a9ae87243b027b83f8b4d1
X-GitHub-Login: Necoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dokuwiki has a plethora of small extra config files. Currently those are
not handled by the combine functionality and have to be added using
`overrideAttrs`.

This adds the `extraConfigs` parameter that takes name-path-pairs that
are then linked into the config folder.
---
 nixos/tests/dokuwiki.nix             | 10 +++++-----
 pkgs/by-name/do/dokuwiki/package.nix | 12 ++++++++++--
 2 files changed, 15 insertions(+), 7 deletions(-)

diff --git a/nixos/tests/dokuwiki.nix b/nixos/tests/dokuwiki.nix
index 2e30ab269c22..dae7105172cb 100644
--- a/nixos/tests/dokuwiki.nix
+++ b/nixos/tests/dokuwiki.nix
@@ -30,11 +30,11 @@ let
     r13y  reproducibility
   '';
 
-  dwWithAcronyms = pkgs.dokuwiki.overrideAttrs (prev: {
-    installPhase = prev.installPhase or "" + ''
-      ln -sf ${acronymsFile} $out/share/dokuwiki/conf/acronyms.local.conf
-    '';
-  });
+  dwWithAcronyms = pkgs.dokuwiki.combine {
+    extraConfigs = {
+      "acronyms.local.conf" = acronymsFile;
+    };
+  };
 
   mkNode =
     webserver:
diff --git a/pkgs/by-name/do/dokuwiki/package.nix b/pkgs/by-name/do/dokuwiki/package.nix
index 980073366c38..0796e233496a 100644
--- a/pkgs/by-name/do/dokuwiki/package.nix
+++ b/pkgs/by-name/do/dokuwiki/package.nix
@@ -65,6 +65,7 @@ stdenv.mkDerivation rec {
         localConfig ? null,
         pluginsConfig ? null,
         aclConfig ? null,
+        extraConfigs ? { },
         pname ? (p: "${p.pname}-combined"),
       }:
       let
@@ -76,6 +77,12 @@ stdenv.mkDerivation rec {
               ""
             ]
           );
+
+        configs = {
+          "local.php" = localConfig;
+          "plugins.local.php" = pluginsConfig;
+        }
+        // extraConfigs;
       in
       basePackage.overrideAttrs (prev: {
         pname = if builtins.isFunction pname then pname prev else pname;
@@ -87,8 +94,9 @@ stdenv.mkDerivation rec {
           ${lib.concatMapStringsSep "\n" (
             plugin: "cp -r ${toString plugin} $out/share/dokuwiki/lib/plugins/${plugin.name}"
           ) plugins}
-          ${isNotEmpty localConfig "ln -sf ${localConfig} $out/share/dokuwiki/conf/local.php"}
-          ${isNotEmpty pluginsConfig "ln -sf ${pluginsConfig} $out/share/dokuwiki/conf/plugins.local.php"}
+          ${lib.concatMapAttrsStringSep "\n" (
+            name: path: "${isNotEmpty path "ln -sf ${path} $out/share/dokuwiki/conf/${name}"}"
+          ) configs}
           ${isNotEmpty aclConfig "ln -sf ${aclConfig} $out/share/dokuwiki/acl.auth.php"}
         '';
       });
