From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/55] xemu: use cacert setup hook
Date: Mon, 02 Nov 2026 06:20:29 +0000
Message-ID: <582104.patch.18222573b2b9@nixpkgs.nixlore.dev>
In-Reply-To: <582104@nixpkgs.nixlore.dev>
References: <582104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582104/commits/18222573b2b92550cdb0b8a892ca9ee9553ffee5
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xe/xemu/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xe/xemu/package.nix b/pkgs/by-name/xe/xemu/package.nix
index b70955b2f10d..a99b3f1bb8bb 100644
--- a/pkgs/by-name/xe/xemu/package.nix
+++ b/pkgs/by-name/xe/xemu/package.nix
@@ -51,7 +51,6 @@ stdenv.mkDerivation (finalAttrs: {
     # also fetch required git submodules
     postFetch = ''
       cd "$out"
-      export NIX_SSL_CERT_FILE=${cacert}/etc/ssl/certs/ca-bundle.crt
 
       meson subprojects download \
         SPIRV-Reflect VulkanMemoryAllocator berkeley-softfloat-3 berkeley-testfloat-3 genconfig glslang imgui \
@@ -61,6 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
   __structuredAttrs = true;
   nativeBuildInputs = [
+    cacert
     meson
     cmake
     ninja
