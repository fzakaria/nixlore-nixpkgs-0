From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tinygltf: add tests
Date: Sat, 02 May 2026 09:26:32 +0000
Message-ID: <515799.patch.3e61645c0d11@nixpkgs.nixlore.dev>
In-Reply-To: <515799@nixpkgs.nixlore.dev>
References: <515799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515799/commits/3e61645c0d11093b6e0614db2d93415b7bfbf1fb
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tinygltf/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ti/tinygltf/package.nix b/pkgs/by-name/ti/tinygltf/package.nix
index 92d90ac3d9c2..88d611cc9c24 100644
--- a/pkgs/by-name/ti/tinygltf/package.nix
+++ b/pkgs/by-name/ti/tinygltf/package.nix
@@ -35,11 +35,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     (lib.cmakeBool "TINYGLTF_INSTALL_VENDOR" false)
+    (lib.cmakeBool "TINYGLTF_USE_CUSTOM_JSON" false) # faster but vibe-coded
+    (lib.cmakeBool "TINYGLTF_BUILD_TESTS" finalAttrs.doCheck)
   ];
 
+  doCheck = true;
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
+    changelog = "https://github.com/syoyo/tinygltf/releases/tag/${finalAttrs.src.tag}";
     description = "Header only C++11 tiny glTF 2.0 library";
     homepage = "https://github.com/syoyo/tinygltf";
     license = lib.licenses.mit;
