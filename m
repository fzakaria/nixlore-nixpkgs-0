From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vulkan-validation-layers: fix build
Date: Fri, 10 Jul 2026 14:49:16 +0000
Message-ID: <540384.patch.4c651e92a345@nixpkgs.nixlore.dev>
In-Reply-To: <540384@nixpkgs.nixlore.dev>
References: <540384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540384/commits/4c651e92a3459caf5807410bf1789fe5b33188ec
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vu/vulkan-validation-layers/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/vu/vulkan-validation-layers/package.nix b/pkgs/by-name/vu/vulkan-validation-layers/package.nix
index 432825de08fc..da29727140ac 100644
--- a/pkgs/by-name/vu/vulkan-validation-layers/package.nix
+++ b/pkgs/by-name/vu/vulkan-validation-layers/package.nix
@@ -64,6 +64,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     "-DBUILD_LAYER_SUPPORT_FILES=ON"
+    # this defaults to on; it will fail in the nix sandbox due to needing
+    # networking and we pass them via buildInputs anyways
+    "-DUPDATE_DEPS=OFF"
     # Hide dev warnings that are useless for packaging
     "-Wno-dev"
   ];
