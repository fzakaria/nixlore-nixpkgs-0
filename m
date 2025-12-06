From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/19] nixos/kresd, nixos/knot-resolver: fix assertion format
Date: Sat, 06 Dec 2025 00:13:56 +0000
Message-ID: <468271.patch.b45c2763fcf9@nixpkgs.nixlore.dev>
In-Reply-To: <468271@nixpkgs.nixlore.dev>
References: <468271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468271/commits/b45c2763fcf95cdc657fb4cd26d85ecb7c241f86
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These bad assertions were added in PR #463467

(cherry picked from commit 09aa6e1f3b2b856cd9c00eba13f5133c890ed0de)
---
 nixos/modules/services/networking/knot-resolver.nix | 11 +++++++++--
 nixos/modules/services/networking/kresd.nix         | 10 ++++++++--
 2 files changed, 17 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/networking/knot-resolver.nix b/nixos/modules/services/networking/knot-resolver.nix
index f669aa3db383..9ae940182a30 100644
--- a/nixos/modules/services/networking/knot-resolver.nix
+++ b/nixos/modules/services/networking/knot-resolver.nix
@@ -112,8 +112,15 @@ in
     };
     users.groups.knot-resolver = { };
     networking.resolvconf.useLocalResolver = lib.mkDefault true;
-    assertions = lib.optionals (lib.versions.major cfg.package.version == 5) [
-      "services.knot-resolver only works with knot-resolver 6 or later. Please use services.kresd for knot-resolver 5."
+
+    assertions = [
+      {
+        assertion = lib.versionAtLeast cfg.package.version "6.0.0";
+        message = ''
+          services.knot-resolver only works with knot-resolver 6 or later.
+          Please use services.kresd for knot-resolver 5.
+        '';
+      }
     ];
 
     environment = {
diff --git a/nixos/modules/services/networking/kresd.nix b/nixos/modules/services/networking/kresd.nix
index 88f6526d19d7..0dc8050c2e29 100644
--- a/nixos/modules/services/networking/kresd.nix
+++ b/nixos/modules/services/networking/kresd.nix
@@ -135,8 +135,14 @@ in
 
   ###### implementation
   config = lib.mkIf cfg.enable {
-    assertions = lib.optionals (lib.versions.major cfg.package.version > 5) [
-      "services.kresd only works with knot-resolver 5. Please use services.knot-resolver for knot-resolver 6 and newer."
+    assertions = [
+      {
+        assertion = lib.versionOlder cfg.package.version "6.0.0";
+        message = ''
+          services.kresd only works with knot-resolver 5.
+          Please use services.knot-resolver for knot-resolver 6 and newer.
+        '';
+      }
     ];
     environment = {
       etc."knot-resolver/kresd.conf".source = configFile; # not required
