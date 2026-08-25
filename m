From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-output-monitor: allow overriding generated package more easily
Date: Tue, 25 Aug 2026 14:13:29 +0000
Message-ID: <556416.patch.1a3b353a1d82@nixpkgs.nixlore.dev>
In-Reply-To: <556416@nixpkgs.nixlore.dev>
References: <556416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556416/commits/1a3b353a1d823948848d56ed8ac4fc0b613d988f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would find this useful for developing patches out-of-tree and using the
patched version in other packages (as this allows me to use an overlay
instead of re-defining the entire nom package).

(cherry picked from commit 6d27518c88e9dfecc2a0474f42627f88c7170b3a)
---
 pkgs/by-name/ni/nix-output-monitor/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ni/nix-output-monitor/package.nix b/pkgs/by-name/ni/nix-output-monitor/package.nix
index f6f4dda17d45..2787df1ff622 100644
--- a/pkgs/by-name/ni/nix-output-monitor/package.nix
+++ b/pkgs/by-name/ni/nix-output-monitor/package.nix
@@ -3,6 +3,7 @@
   haskellPackages,
   installShellFiles,
   lib,
+  extraComposeFunctions ? [ ],
 }:
 let
   inherit (haskell.lib.compose) justStaticExecutables overrideCabal;
@@ -27,7 +28,10 @@ let
   };
   raw-pkg = haskellPackages.callPackage ./generated-package.nix { };
 in
-lib.pipe raw-pkg [
-  (overrideCabal overrides)
-  justStaticExecutables
-]
+lib.pipe raw-pkg (
+  [
+    (overrideCabal overrides)
+    justStaticExecutables
+  ]
+  ++ extraComposeFunctions
+)
