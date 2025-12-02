From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gemstash: qualify lib attributes, hardcode pname
Date: Tue, 02 Dec 2025 00:33:00 +0000
Message-ID: <466988.patch.2ea685556691@nixpkgs.nixlore.dev>
In-Reply-To: <466988@nixpkgs.nixlore.dev>
References: <466988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466988/commits/2ea68555669169a3215390039017398e4db4ced7
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 02e7276eeeb54e2d9968c2373da6cfb3ac3945bf)
---
 pkgs/by-name/ge/gemstash/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ge/gemstash/package.nix b/pkgs/by-name/ge/gemstash/package.nix
index 8256c82baa28..9d71a784750a 100644
--- a/pkgs/by-name/ge/gemstash/package.nix
+++ b/pkgs/by-name/ge/gemstash/package.nix
@@ -5,20 +5,22 @@
   nixosTests,
 }:
 
-bundlerApp rec {
+bundlerApp {
   pname = "gemstash";
   gemdir = ./.;
-  exes = [ pname ];
+  exes = [ "gemstash" ];
 
   passthru = {
-    updateScript = bundlerUpdateScript pname;
+    updateScript = bundlerUpdateScript "gemstash";
     tests = { inherit (nixosTests) gemstash; };
   };
 
-  meta = with lib; {
+  meta = {
     description = "Cache for RubyGems.org and a private gem server";
     homepage = "https://github.com/rubygems/gemstash";
-    license = licenses.mit;
-    maintainers = [ maintainers.viraptor ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      viraptor
+    ];
   };
 }
