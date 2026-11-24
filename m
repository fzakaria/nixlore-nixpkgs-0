From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] pkgs/python/mk-python-derivation: move pythonAtLeast call upwards
Date: Tue, 24 Nov 2026 19:50:41 +0000
Message-ID: <592689.patch.607bb7bcba33@nixpkgs.nixlore.dev>
In-Reply-To: <592689@nixpkgs.nixlore.dev>
References: <592689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592689/commits/607bb7bcba3357d583220a8ed28caaa6fe3af2ea
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/mk-python-derivation.nix           | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index 9b3ade378368..bb70628fa2d3 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -53,6 +53,7 @@ let
     ;
 
   buildIsHost = lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform;
+  pythonAtLeast33 = python.pythonAtLeast "3.3";
 
   leftPadName =
     name: against:
@@ -405,10 +406,8 @@ lib.extendMkDerivation {
           && pyproject == true
           && !isBootstrapPackage
         ) metadataCheckHooks
-        ++ optionals (
-          # Optionally enforce PEP420 for python3
-          python.pythonAtLeast "3.3"
-        ) namespaceHooks
+        # Optionally enforce PEP420 for python3
+        ++ optionals pythonAtLeast33 namespaceHooks
         ++ optionals withDistOutput withDistHooks
         ++ nativeBuildInputs
         ++ getFinalPassthru "build-system";
