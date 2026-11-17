From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.badauth: 0.1.4-unstable-2025-10-09 -> 0.1.7
Date: Tue, 17 Nov 2026 12:32:26 +0000
Message-ID: <589497.patch.e93bd4946b61@nixpkgs.nixlore.dev>
In-Reply-To: <589497@nixpkgs.nixlore.dev>
References: <589497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589497/commits/e93bd4946b617054a74048974d0f48efffbbe1f4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/badauth/default.nix           | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/badauth/default.nix b/pkgs/development/python-modules/badauth/default.nix
index f0c426687f56..4fb042ce4ae7 100644
--- a/pkgs/development/python-modules/badauth/default.nix
+++ b/pkgs/development/python-modules/badauth/default.nix
@@ -3,22 +3,20 @@
   asn1crypto,
   asysocks,
   buildPythonPackage,
-  fetchFromGitHub,
+  fetchPypi,
   kerbad,
   setuptools,
   unicrypto,
 }:
 
-buildPythonPackage {
+buildPythonPackage (finalAttrs: {
   pname = "badauth";
-  version = "0.1.4-unstable-2025-10-09";
+  version = "0.1.7";
   pyproject = true;
 
-  src = fetchFromGitHub {
-    owner = "CravateRouge";
-    repo = "badauth";
-    rev = "86d6091470c98e1a5f6dc4b8749053189372bb53"; # no tag available
-    hash = "sha256-p7V5WkQ48b1IqCPwmJfbCiyqekfp9zW41J81JHyZNUQ=";
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-kv+U0sUveJsSrLondCpVy/G+EAVnTEl/rGC7Z27qCKc=";
   };
 
   build-system = [ setuptools ];
@@ -41,4 +39,4 @@ buildPythonPackage {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
