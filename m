From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] taisei: fix gles30 and sdlgpu backends on linux
Date: Mon, 03 Aug 2026 15:36:18 +0000
Message-ID: <548853.patch.8c37f1e03cf8@nixpkgs.nixlore.dev>
In-Reply-To: <548853@nixpkgs.nixlore.dev>
References: <548853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548853/commits/8c37f1e03cf851dcc2a68ede175892924adf4e51
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These two backends were not working on linux prior to this update, and
so, support for them were disabled for the linux builds.

Now that they work properly, this patch remove the `isDarwin` gate so
both platforms have the necessary dependencies.
---
 pkgs/by-name/ta/taisei/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/ta/taisei/package.nix b/pkgs/by-name/ta/taisei/package.nix
index cff55a493e7c..cc45f84199d2 100644
--- a/pkgs/by-name/ta/taisei/package.nix
+++ b/pkgs/by-name/ta/taisei/package.nix
@@ -73,8 +73,6 @@ stdenv.mkDerivation (finalAttrs: {
     mimalloc
     libogg
     libunibreak
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
     glslang
     spirv-cross
   ]
@@ -91,7 +89,6 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonEnable "install_freedesktop" stdenv.hostPlatform.isLinux)
     (lib.mesonEnable "install_macos_bundle" stdenv.hostPlatform.isDarwin)
     (lib.mesonEnable "install_relocatable" stdenv.hostPlatform.isDarwin)
-    (lib.mesonEnable "shader_transpiler" stdenv.hostPlatform.isDarwin)
   ];
 
   preConfigure = ''
