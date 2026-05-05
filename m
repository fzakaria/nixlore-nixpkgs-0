From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.coal: Revert fix build with boost 1.89
Date: Tue, 05 May 2026 16:56:47 +0000
Message-ID: <516944.patch.e4855e662f5f@nixpkgs.nixlore.dev>
In-Reply-To: <516944@nixpkgs.nixlore.dev>
References: <516944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516944/commits/e4855e662f5f32b1afc7c48c6565d5283c09b07d
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit eb953e23722cf5a10d87e9a1b7aaf409488689d7.
Fixed upstream in 3.0.3
---
 pkgs/development/python-modules/coal/default.nix | 11 -----------
 1 file changed, 11 deletions(-)

diff --git a/pkgs/development/python-modules/coal/default.nix b/pkgs/development/python-modules/coal/default.nix
index 30bd354bbdcc..28a7e1642d4f 100644
--- a/pkgs/development/python-modules/coal/default.nix
+++ b/pkgs/development/python-modules/coal/default.nix
@@ -17,17 +17,6 @@ toPythonModule (
   coal.overrideAttrs (super: {
     pname = "py-${super.pname}";
 
-    # Finding `boost_system` fails because the stub compiled library of
-    # Boost.System, which has been a header-only library since 1.69, was
-    # removed in 1.89.
-    # See https://www.boost.org/releases/1.89.0/ for details.
-    postPatch = ''
-      substituteInPlace CMakeLists.txt \
-        --replace-fail \
-          "find_package(Boost REQUIRED COMPONENTS system)" \
-          "find_package(Boost REQUIRED OPTIONAL_COMPONENTS system)"
-    '';
-
     cmakeFlags = super.cmakeFlags ++ [
       (lib.cmakeBool "BUILD_PYTHON_INTERFACE" true)
       (lib.cmakeBool "BUILD_STANDALONE_PYTHON_INTERFACE" buildStandalone)
