From: "Walter Huf" <hufman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mopidy-argos: 1.17.0 -> 1.19.1
Date: Thu, 24 Sep 2026 10:02:04 +0000
Message-ID: <566462.patch.ebd27657f8bb@nixpkgs.nixlore.dev>
In-Reply-To: <566462@nixpkgs.nixlore.dev>
References: <566462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566462/commits/ebd27657f8bb4a6b7b9121a02dfc085e86b90281
X-GitHub-Login: hufman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mopidy-argos/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/mopidy-argos/package.nix b/pkgs/by-name/mo/mopidy-argos/package.nix
index ac6ed130e038..744a991e73fb 100644
--- a/pkgs/by-name/mo/mopidy-argos/package.nix
+++ b/pkgs/by-name/mo/mopidy-argos/package.nix
@@ -13,14 +13,14 @@
 }:
 python3Packages.buildPythonApplication rec {
   pname = "mopidy-argos";
-  version = "1.17.0";
+  version = "1.19.1";
   pyproject = false; # Built with meson
 
   src = fetchFromGitHub {
     owner = "orontee";
     repo = "argos";
     tag = "v${version}";
-    hash = "sha256-U6frnCor14dIDtgwn83dln+76NoIqBqPiwYLkVaa/x8=";
+    hash = "sha256-7H+4bISOm7tdv8JLOSee+hof9zjR8gRpaBFYWeD8mBw=";
   };
   postPatch = ''
     patchShebangs build-aux/meson/postinstall.py
@@ -38,6 +38,7 @@ python3Packages.buildPythonApplication rec {
 
   dependencies = with python3Packages; [
     aiohttp
+    colorlog
     pycairo
     pygobject3
     pyxdg
