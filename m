From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.cot: use finalAttrs
Date: Thu, 27 Aug 2026 13:14:13 +0000
Message-ID: <557047.patch.6e176f174c64@nixpkgs.nixlore.dev>
In-Reply-To: <557047@nixpkgs.nixlore.dev>
References: <557047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557047/commits/6e176f174c64d8468541b8bd802593a60f32a92e
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cot/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/cot/default.nix b/pkgs/development/python-modules/cot/default.nix
index 23880cd3a367..7d3b3b9c6d88 100644
--- a/pkgs/development/python-modules/cot/default.nix
+++ b/pkgs/development/python-modules/cot/default.nix
@@ -18,13 +18,14 @@
   versioneer,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "cot";
   version = "2.2.1";
   format = "setuptools";
 
   src = fetchPypi {
-    inherit pname version;
+    pname = "cot";
+    inherit (finalAttrs) version;
     hash = "sha256-9LNVNBX5DarGVvidPoLnmz11F5Mjm7FzpoO0zAzrJjU=";
   };
 
@@ -95,4 +96,4 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ evanjs ];
   };
-}
+})
