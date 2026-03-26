From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] python3Packages.pyarlo: migrate to finalattrs and modernize
Date: Thu, 26 Mar 2026 20:55:57 +0000
Message-ID: <503851.patch.28ec90ec2178@nixpkgs.nixlore.dev>
In-Reply-To: <503851@nixpkgs.nixlore.dev>
References: <503851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503851/commits/28ec90ec217821bb1fd46fcc7ace296595959881
X-GitHub-Login: artur-sannikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyarlo/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyarlo/default.nix b/pkgs/development/python-modules/pyarlo/default.nix
index 9857448333cc..7952d46aee34 100644
--- a/pkgs/development/python-modules/pyarlo/default.nix
+++ b/pkgs/development/python-modules/pyarlo/default.nix
@@ -10,7 +10,7 @@
   sseclient-py,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalattrs: {
   pname = "pyarlo";
   version = "0.2.4";
   pyproject = true;
@@ -18,7 +18,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "tchellomello";
     repo = "python-arlo";
-    rev = version;
+    tag = finalattrs.version;
     sha256 = "0pp7y2llk4xnf6zh57j5xas0gw5zqm42qaqssd8p4qa3g5rds8k3";
   };
 
@@ -40,7 +40,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python library to work with Netgear Arlo cameras";
     homepage = "https://github.com/tchellomello/python-arlo";
-    license = with lib.licenses; [ lgpl3Plus ];
+    changelog = "https://github.com/tchellomello/python-arlo/releases/tag/${finalattrs.src.tag}";
+    license = lib.licenses.lgpl3Plus;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
