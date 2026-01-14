From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.ospd: prefer meta.broken over disabled by platform
Date: Wed, 14 Jan 2026 11:34:19 +0000
Message-ID: <480015.patch.6300da1809e1@nixpkgs.nixlore.dev>
In-Reply-To: <480015@nixpkgs.nixlore.dev>
References: <480015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480015/commits/6300da1809e1f21816978da7bf03730d74d306b4
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ospd/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/ospd/default.nix b/pkgs/development/python-modules/ospd/default.nix
index cffeb4e6cb68..615ff3c2693f 100644
--- a/pkgs/development/python-modules/ospd/default.nix
+++ b/pkgs/development/python-modules/ospd/default.nix
@@ -9,7 +9,6 @@
   paramiko,
   psutil,
   pytestCheckHook,
-  pythonOlder,
 }:
 
 buildPythonPackage rec {
@@ -17,8 +16,6 @@ buildPythonPackage rec {
   version = "21.4.4";
   format = "setuptools";
 
-  disabled = pythonOlder "3.7" || stdenv.hostPlatform.isDarwin;
-
   src = fetchFromGitHub {
     owner = "greenbone";
     repo = "ospd";
@@ -44,5 +41,6 @@ buildPythonPackage rec {
     changelog = "https://github.com/greenbone/ospd/releases/tag/v${version}";
     license = with lib.licenses; [ agpl3Plus ];
     maintainers = with lib.maintainers; [ fab ];
+    broken = stdenv.hostPlatform.isDarwin;
   };
 }
