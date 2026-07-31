From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.ttach: modernize
Date: Fri, 31 Jul 2026 15:41:08 +0000
Message-ID: <547809.patch.4812a2537b1e@nixpkgs.nixlore.dev>
In-Reply-To: <547809@nixpkgs.nixlore.dev>
References: <547809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547809/commits/4812a2537b1e9f2c02abc0d0855f30abf258ab30
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ttach/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/ttach/default.nix b/pkgs/development/python-modules/ttach/default.nix
index d0741ca744d4..c8f239f033c2 100644
--- a/pkgs/development/python-modules/ttach/default.nix
+++ b/pkgs/development/python-modules/ttach/default.nix
@@ -7,15 +7,17 @@
   lib,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "ttach";
   version = "0.0.3";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "qubvel";
     repo = "ttach";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-R6QO+9hv0eI7dZW5iJf096+LU1q+vnmOpveurgZemPc=";
   };
 
@@ -31,4 +33,4 @@ buildPythonPackage rec {
     homepage = "https://github.com/qubvel/ttach";
     license = lib.licenses.mit;
   };
-}
+})
