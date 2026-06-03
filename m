From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] timetrap: use default ruby
Date: Wed, 03 Jun 2026 06:03:47 +0000
Message-ID: <527421.patch.bb1ade717520@nixpkgs.nixlore.dev>
In-Reply-To: <527421@nixpkgs.nixlore.dev>
References: <527421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527421/commits/bb1ade717520eac49ac7318d9c514abd7ea76ef1
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/timetrap/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ti/timetrap/package.nix b/pkgs/by-name/ti/timetrap/package.nix
index 08f983baa1d7..599403501ea1 100644
--- a/pkgs/by-name/ti/timetrap/package.nix
+++ b/pkgs/by-name/ti/timetrap/package.nix
@@ -1,7 +1,6 @@
 {
   stdenv,
   lib,
-  ruby_3_4,
   bundlerEnv,
   bundlerApp,
   bundlerUpdateScript,
@@ -11,7 +10,7 @@
 let
   pname = "timetrap";
 
-  ttBundlerApp = (bundlerApp.override { ruby = ruby_3_4; }) {
+  ttBundlerApp = bundlerApp {
     inherit pname;
     gemdir = ./.;
     exes = [
@@ -22,7 +21,7 @@ let
     passthru.updateScript = bundlerUpdateScript "timetrap";
   };
 
-  ttGem = (bundlerEnv.override { ruby = ruby_3_4; }) {
+  ttGem = bundlerEnv {
     inherit pname;
     gemdir = ./.;
   };
