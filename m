From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.digi-xbee: use finalAttrs, __structuredAttrs
Date: Sun, 09 Aug 2026 03:18:34 +0000
Message-ID: <550681.patch.056c7d8cec3f@nixpkgs.nixlore.dev>
In-Reply-To: <550681@nixpkgs.nixlore.dev>
References: <550681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550681/commits/056c7d8cec3fb9d0c004e9455673e93c69863e39
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/digi-xbee/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/digi-xbee/default.nix b/pkgs/development/python-modules/digi-xbee/default.nix
index 9e6b32cd1116..aedf61abaeb8 100644
--- a/pkgs/development/python-modules/digi-xbee/default.nix
+++ b/pkgs/development/python-modules/digi-xbee/default.nix
@@ -7,14 +7,16 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "digi-xbee";
   version = "1.5.0";
+
+  __structuredAttrs = true;
   pyproject = true;
 
   src = fetchPypi {
     pname = "digi_xbee";
-    inherit version;
+    inherit (finalAttrs) version;
     hash = "sha256-amUrhHIpeRHuShD0cxb2sbbRTpJQZ9/b8otsa1Bo+bI=";
   };
 
@@ -52,4 +54,4 @@ buildPythonPackage rec {
     license = lib.licenses.mpl20;
     maintainers = with lib.maintainers; [ jefflabonte ];
   };
-}
+})
