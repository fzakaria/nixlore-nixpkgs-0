From: "Winter M" <winter@antithesis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] nixos/systemd: allow disabling the path default for services
Date: Mon, 16 Feb 2026 12:12:43 +0000
Message-ID: <491013.patch.a684e9b6723c@nixpkgs.nixlore.dev>
In-Reply-To: <491013@nixpkgs.nixlore.dev>
References: <491013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491013/commits/a684e9b6723c69b3f7feed82015029c6b8268eaf
X-GitHub-Login: Goldmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are times where I want to have services without this default,
especially when writing overrides.

(cherry picked from commit 1312b27c07f0b4c37bd46a07fedaad7d37f96244)
---
 nixos/lib/systemd-lib.nix          | 24 +++++++++++++-----------
 nixos/lib/systemd-unit-options.nix |  8 ++++++++
 2 files changed, 21 insertions(+), 11 deletions(-)

diff --git a/nixos/lib/systemd-lib.nix b/nixos/lib/systemd-lib.nix
index 9db4c6fb8c47..734ab3f28b14 100644
--- a/nixos/lib/systemd-lib.nix
+++ b/nixos/lib/systemd-lib.nix
@@ -688,17 +688,19 @@ rec {
       };
     };
 
-  stage2ServiceConfig = {
-    imports = [ serviceConfig ];
-    # Default path for systemd services. Should be quite minimal.
-    config.path = mkAfter [
-      pkgs.coreutils
-      pkgs.findutils
-      pkgs.gnugrep
-      pkgs.gnused
-      systemd
-    ];
-  };
+  stage2ServiceConfig =
+    { config, ... }:
+    {
+      imports = [ serviceConfig ];
+      # Default path for systemd services. Should be quite minimal.
+      config.path = mkIf config.enableDefaultPath (mkAfter [
+        pkgs.coreutils
+        pkgs.findutils
+        pkgs.gnugrep
+        pkgs.gnused
+        systemd
+      ]);
+    };
 
   stage1ServiceConfig = serviceConfig;
 
diff --git a/nixos/lib/systemd-unit-options.nix b/nixos/lib/systemd-unit-options.nix
index eff78fef265d..5e85a9c2a1d9 100644
--- a/nixos/lib/systemd-unit-options.nix
+++ b/nixos/lib/systemd-unit-options.nix
@@ -379,6 +379,14 @@ rec {
           '';
         };
 
+        enableDefaultPath = mkOption {
+          default = true;
+          type = types.bool;
+          description = ''
+            Whether to append a minimal default {env}`PATH` environment variable to the service, containing common system utilities.
+          '';
+        };
+
         serviceConfig = mkOption {
           default = { };
           example = {
