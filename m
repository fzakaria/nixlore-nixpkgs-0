From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/69] python3Packages.aerosandbox: use finalAttrs
Date: Sun, 04 Jan 2026 23:17:49 +0000
Message-ID: <476981.patch.fa34d8869673@nixpkgs.nixlore.dev>
In-Reply-To: <476981@nixpkgs.nixlore.dev>
References: <476981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476981/commits/fa34d88696734de7f078c2871c9b1b249a59cfa5
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aerosandbox
---
 pkgs/development/python-modules/aerosandbox/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/aerosandbox/default.nix b/pkgs/development/python-modules/aerosandbox/default.nix
index 4171664f735c..b8e0122fe1c4 100644
--- a/pkgs/development/python-modules/aerosandbox/default.nix
+++ b/pkgs/development/python-modules/aerosandbox/default.nix
@@ -14,14 +14,15 @@
   casadi,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "aerosandbox";
   version = "4.2.8";
   format = "wheel";
 
   src = fetchPypi {
     pname = "AeroSandbox";
-    inherit version format;
+    inherit (finalAttrs) version;
+    format = "wheel";
 
     python = "py3";
     dist = "py3";
@@ -49,4 +50,4 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ sigmanificient ];
   };
-}
+})
