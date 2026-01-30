From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.dvc-webdav: migrate to finalAttrs
Date: Fri, 30 Jan 2026 20:40:44 +0000
Message-ID: <485463.patch.260446fdd796@nixpkgs.nixlore.dev>
In-Reply-To: <485463@nixpkgs.nixlore.dev>
References: <485463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485463/commits/260446fdd7965e065cd216751c6f48df48a5a434
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dvc-webdav/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/dvc-webdav/default.nix b/pkgs/development/python-modules/dvc-webdav/default.nix
index 1e6d5d8641bb..2a727e8032c0 100644
--- a/pkgs/development/python-modules/dvc-webdav/default.nix
+++ b/pkgs/development/python-modules/dvc-webdav/default.nix
@@ -8,14 +8,14 @@
   webdav4,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "dvc-webdav";
   version = "3.0.1";
   pyproject = true;
 
   src = fetchPypi {
     pname = "dvc_webdav";
-    inherit version;
+    inherit (finalAttrs) version;
     hash = "sha256-PA0Er7CYWiwVbwtxn0uUN85KzTRmR9j2/uBDtekXx24";
   };
 
@@ -41,4 +41,4 @@ buildPythonPackage rec {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
