From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kitty: use fetchGoModules
Date: Sun, 25 Oct 2026 06:12:36 +0000
Message-ID: <578640.patch.3de8d73a9e60@nixpkgs.nixlore.dev>
In-Reply-To: <578640@nixpkgs.nixlore.dev>
References: <578640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578640/commits/3de8d73a9e602d5fcab904aeaa551531988db80b
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ki/kitty/package.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ki/kitty/package.nix b/pkgs/by-name/ki/kitty/package.nix
index d76e5c08b921..6be6640e8077 100644
--- a/pkgs/by-name/ki/kitty/package.nix
+++ b/pkgs/by-name/ki/kitty/package.nix
@@ -41,7 +41,7 @@
   fish,
   nixosTests,
   go_1_26,
-  buildGo126Module,
+  fetchGoModules,
   nix-update-script,
   makeBinaryWrapper,
   darwin,
@@ -62,12 +62,11 @@ buildPythonApplication rec {
     hash = "sha256-CSSjL931OLZ9wwz9E3rAfMcm+TpczVJzJh9MPfuKmVU=";
   };
 
-  goModules =
-    (buildGo126Module {
-      pname = "kitty-go-modules";
-      inherit src version;
-      vendorHash = "sha256-Oo5ehjdq4HcTxZcKi/rwz8dDZYGxdSS8cqIkbdLBrb8=";
-    }).goModules;
+  goModules = fetchGoModules {
+    pname = "kitty-go-modules";
+    inherit src version;
+    hash = "sha256-Oo5ehjdq4HcTxZcKi/rwz8dDZYGxdSS8cqIkbdLBrb8=";
+  };
 
   buildInputs = [
     harfbuzz
