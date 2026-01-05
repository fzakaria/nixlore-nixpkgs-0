From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/15] python3Packages.openusd: remove superfluous stdenv parameter to buildPythonApplication
Date: Mon, 05 Jan 2026 20:40:28 +0000
Message-ID: <477273.patch.a1f34ea46088@nixpkgs.nixlore.dev>
In-Reply-To: <477273@nixpkgs.nixlore.dev>
References: <477273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477273/commits/a1f34ea46088f4cc570e34037f8e5493418497f2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Passing `stdenv` directly to `buildPythonPackage` or `buildPythonApplication`
is deprecated with `oldestSupportedRelease = 2511`.
Passing the normal `stdenv` to `buildPythonApplication` doensn't do anything.

(cherry picked from commit 00a680dcfd33bc1f46a827f5f5ed4834cad220b6)
---
 pkgs/development/python-modules/openusd/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/openusd/default.nix b/pkgs/development/python-modules/openusd/default.nix
index 0354d1c923a6..7b7a8cf09168 100644
--- a/pkgs/development/python-modules/openusd/default.nix
+++ b/pkgs/development/python-modules/openusd/default.nix
@@ -33,6 +33,7 @@
   python,
   qt6,
   setuptools,
+  stdenv,
   onetbb,
   withDocs ? false,
   withOsl ? true,
@@ -61,8 +62,6 @@ buildPythonPackage rec {
     hash = "sha256-gxikEC4MqTkhgYaRsCVYtS/VmXClSaCMdzpQ0LmiR7Q=";
   };
 
-  stdenv = python.stdenv;
-
   outputs = [ "out" ] ++ lib.optional withDocs "doc";
 
   patches = [
