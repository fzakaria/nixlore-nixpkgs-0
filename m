From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lib: add importService
Date: Sun, 05 Apr 2026 20:17:47 +0000
Message-ID: <507052.patch.da99cb1b771f@nixpkgs.nixlore.dev>
In-Reply-To: <507052@nixpkgs.nixlore.dev>
References: <507052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507052/commits/da99cb1b771f621c0e4ec40aa500c0172adc68ca
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Consumers of the modular service infrastructure -- nix-darwin, home-manager,
NixOS -- had to spell out a relative path to `lib/services/service.nix` to get
the portable service base module. Now that `lib/` is self-contained, `lib` can
hand it out itself.

Assisted-by: Claude:claude-opus-5
---
 lib/default.nix              | 1 +
 nixos/doc/manual/default.nix | 3 +--
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/default.nix b/lib/default.nix
index 35d40acfb035..56baba8708c5 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -90,6 +90,7 @@ let
       # domain-specific
       fetchers = callLibs ./fetchers.nix;
       services = callLibs ./services/lib.nix;
+      importService = self.modules.importApply ./services/service.nix;
 
       # Modules that are not specific to a module class
       genericModules = {
diff --git a/nixos/doc/manual/default.nix b/nixos/doc/manual/default.nix
index 78f44ad9ad74..e9ecc6c02bff 100644
--- a/nixos/doc/manual/default.nix
+++ b/nixos/doc/manual/default.nix
@@ -25,7 +25,6 @@ let
     escapeShellArg
     concatMapStringsSep
     sourceFilesBySuffices
-    modules
     ;
 
   common = import ./common.nix;
@@ -134,7 +133,7 @@ let
     inherit
       (evalModules {
         modules = [
-          (modules.importApply ../../../lib/services/service.nix {
+          (pkgs.lib.importService {
             pkgs = throw "nixos docs / portableServiceOptions: Do not reference pkgs in docs";
           })
         ];
