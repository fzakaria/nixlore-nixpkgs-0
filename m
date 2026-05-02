From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] tinygltf: install bundled libraries
Date: Sat, 02 May 2026 08:02:37 +0000
Message-ID: <515775.patch.e0d36081ed2e@nixpkgs.nixlore.dev>
In-Reply-To: <515775@nixpkgs.nixlore.dev>
References: <515775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515775/commits/e0d36081ed2e238ad66dcfc37f9c041dfeeb05e6
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tinygltf/package.nix | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ti/tinygltf/package.nix b/pkgs/by-name/ti/tinygltf/package.nix
index 6ea3a0ba875e..6ba0367436e1 100644
--- a/pkgs/by-name/ti/tinygltf/package.nix
+++ b/pkgs/by-name/ti/tinygltf/package.nix
@@ -7,16 +7,15 @@
 
   # nativeBuildInputs
   cmake,
-
-  # propagatedBuildInputs
-  nlohmann_json,
-  stb,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tinygltf";
   version = "2.9.7";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "syoyo";
     repo = "tinygltf";
@@ -28,13 +27,10 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
   ];
 
-  propagatedBuildInputs = [
-    nlohmann_json
-    stb
-  ];
-
   cmakeFlags = [
-    (lib.cmakeBool "TINYGLTF_INSTALL_VENDOR" false)
+    # unvendoring will break downstream applications
+    # unless at least patch the CMake modules
+    (lib.cmakeBool "TINYGLTF_INSTALL_VENDOR" true)
   ];
 
   passthru.updateScript = nix-update-script { };
