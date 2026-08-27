From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.opensimplex: 0.4.5 -> 0.4.5.1
Date: Thu, 27 Aug 2026 21:05:23 +0000
Message-ID: <557165.patch.aac4d70b0aeb@nixpkgs.nixlore.dev>
In-Reply-To: <557165@nixpkgs.nixlore.dev>
References: <557165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557165/commits/aac4d70b0aeb8774a735056a942d0b8ace780e68
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/opensimplex/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/opensimplex/default.nix b/pkgs/development/python-modules/opensimplex/default.nix
index 5c29fc76e683..880c22bbb4c3 100644
--- a/pkgs/development/python-modules/opensimplex/default.nix
+++ b/pkgs/development/python-modules/opensimplex/default.nix
@@ -1,21 +1,23 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
+  fetchFromForgejo,
   numpy,
   pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "opensimplex";
-  version = "0.4.5";
+  version = "0.4.5.1";
   format = "setuptools";
 
-  src = fetchFromGitHub {
+  src = fetchFromForgejo {
+    domain = "code.larus.se";
     owner = "lmas";
     repo = "opensimplex";
     rev = "v${version}";
-    sha256 = "sha256-pxPak0H6Rh9KwhIsrnMvBFm1uF5XKb4B3H9cN6DM0g4=";
+    forceFetchGit = true;
+    sha256 = "sha256-pM/vazhFfMip4G31Zj6jv02lEGVYymYCpCVz6sGBwVw=";
   };
 
   propagatedBuildInputs = [ numpy ];
