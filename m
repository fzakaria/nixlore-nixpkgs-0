From: "structix" <janek@schoff.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] video2x: fix build with GCC 16
Date: Mon, 09 Nov 2026 20:50:02 +0000
Message-ID: <585686.patch.cd15e0dd2b9c@nixpkgs.nixlore.dev>
In-Reply-To: <585686@nixpkgs.nixlore.dev>
References: <585686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585686/commits/cd15e0dd2b9c57f623ac18b7c7d432b25b175889
X-GitHub-Login: STRUCTiX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/video2x/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/vi/video2x/package.nix b/pkgs/by-name/vi/video2x/package.nix
index 61134fb94380..eb89463dc8c4 100644
--- a/pkgs/by-name/vi/video2x/package.nix
+++ b/pkgs/by-name/vi/video2x/package.nix
@@ -70,6 +70,8 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     # Don't build the libvideo2x shared library, we only need the CLI tool
     (lib.cmakeBool "BUILD_SHARED_LIBS" false)
+    # Fails to build with C++20 which is the GCC 16 default
+    (lib.cmakeFeature "CMAKE_CXX_STANDARD" "17")
   ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
