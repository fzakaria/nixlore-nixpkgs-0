From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.waybackpy: modernize
Date: Mon, 22 Jun 2026 16:03:46 +0000
Message-ID: <534290.patch.ad297ac4c9d8@nixpkgs.nixlore.dev>
In-Reply-To: <534290@nixpkgs.nixlore.dev>
References: <534290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534290/commits/ad297ac4c9d8fc668ee198ab66a2a3467946b3a5
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/waybackpy/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/waybackpy/default.nix b/pkgs/development/python-modules/waybackpy/default.nix
index 6b8924e0d4e3..f95c25cf6976 100644
--- a/pkgs/development/python-modules/waybackpy/default.nix
+++ b/pkgs/development/python-modules/waybackpy/default.nix
@@ -8,13 +8,15 @@
   requests,
   pytest,
 }:
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "waybackpy";
   version = "3.0.6";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-SXo3F1arp2ROt62g69TtsVy4xTvBNMyXO/AjoSyv+D8=";
   };
 
@@ -36,4 +38,4 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ chpatrick ];
   };
-}
+})
