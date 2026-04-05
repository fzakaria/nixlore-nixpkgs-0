From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] lib/services: expose portable service lib as `lib.services`
Date: Sun, 05 Apr 2026 20:17:46 +0000
Message-ID: <507052.patch.37bc26ef2434@nixpkgs.nixlore.dev>
In-Reply-To: <507052@nixpkgs.nixlore.dev>
References: <507052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507052/commits/37bc26ef24347d5a99916cdef3de590f6dd49f63
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Followup to #506519. Adds `lib.services` so consumers can reference the
portable service infrastructure directly instead of using fragile
relative path imports.
---
 lib/default.nix                                 | 1 +
 lib/services/lib.nix                            | 4 +---
 lib/services/test.nix                           | 2 +-
 nixos/modules/system/service/systemd/system.nix | 2 +-
 4 files changed, 4 insertions(+), 5 deletions(-)

diff --git a/lib/default.nix b/lib/default.nix
index b324c248def1..35d40acfb035 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -89,6 +89,7 @@ let
 
       # domain-specific
       fetchers = callLibs ./fetchers.nix;
+      services = callLibs ./services/lib.nix;
 
       # Modules that are not specific to a module class
       genericModules = {
diff --git a/lib/services/lib.nix b/lib/services/lib.nix
index 02587b6bc810..37249512b65b 100644
--- a/lib/services/lib.nix
+++ b/lib/services/lib.nix
@@ -50,9 +50,7 @@ rec {
     # darwin/modules/services/system.nix
     { lib, config, pkgs, ... }:
     let
-      portable-lib = import <nixpkgs/lib/services/lib.nix> { inherit lib; };
-
-      modularServiceConfiguration = portable-lib.configure {
+      modularServiceConfiguration = lib.services.configure {
         serviceManagerPkgs = pkgs;
         extraRootModules = [
           ./launchd-service.nix    # launchd-specific options (plist generation, etc.)
diff --git a/lib/services/test.nix b/lib/services/test.nix
index 0b08026c335d..b9b921260110 100644
--- a/lib/services/test.nix
+++ b/lib/services/test.nix
@@ -5,7 +5,7 @@ let
 
   inherit (lib) mkOption types;
 
-  portable-lib = import ./lib.nix { inherit lib; };
+  portable-lib = lib.services;
 
   configured = portable-lib.configure {
     serviceManagerPkgs = throw "do not use pkgs in this test";
diff --git a/nixos/modules/system/service/systemd/system.nix b/nixos/modules/system/service/systemd/system.nix
index b1ae25b85118..b0b49b98e500 100644
--- a/nixos/modules/system/service/systemd/system.nix
+++ b/nixos/modules/system/service/systemd/system.nix
@@ -15,7 +15,7 @@ let
     mapAttrsToList
     ;
 
-  portable-lib = import ../../../../../lib/services/lib.nix { inherit lib; };
+  portable-lib = lib.services;
 
   dash =
     before: after:
