From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] timetrap: set pname and version
Date: Sun, 01 Feb 2026 11:57:34 +0000
Message-ID: <485909.patch.84c1ce817885@nixpkgs.nixlore.dev>
In-Reply-To: <485909@nixpkgs.nixlore.dev>
References: <485909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485909/commits/84c1ce8178853a501f454f32373253003d57a4c8
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/timetrap/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ti/timetrap/package.nix b/pkgs/by-name/ti/timetrap/package.nix
index 683a156579e6..08f983baa1d7 100644
--- a/pkgs/by-name/ti/timetrap/package.nix
+++ b/pkgs/by-name/ti/timetrap/package.nix
@@ -9,8 +9,10 @@
 }:
 
 let
+  pname = "timetrap";
+
   ttBundlerApp = (bundlerApp.override { ruby = ruby_3_4; }) {
-    pname = "timetrap";
+    inherit pname;
     gemdir = ./.;
     exes = [
       "t"
@@ -21,14 +23,15 @@ let
   };
 
   ttGem = (bundlerEnv.override { ruby = ruby_3_4; }) {
-    pname = "timetrap";
+    inherit pname;
     gemdir = ./.;
   };
 
 in
 
 stdenv.mkDerivation {
-  name = "timetrap";
+  inherit pname;
+  inherit (ttBundlerApp) version;
 
   dontUnpack = true;
 
