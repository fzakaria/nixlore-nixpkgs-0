From: "erics118" <52634785+erics118@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yabai: restore LC_UUID on the scripting addition
Date: Tue, 04 Aug 2026 21:23:25 +0000
Message-ID: <549299.patch.60cbe8600e29@nixpkgs.nixlore.dev>
In-Reply-To: <549299@nixpkgs.nixlore.dev>
References: <549299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549299/commits/60cbe8600e29c31dafe5b6b2a77add26885d33a6
X-GitHub-Login: erics118
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yabai/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ya/yabai/package.nix b/pkgs/by-name/ya/yabai/package.nix
index e650f1b735f4..67d170a56dfd 100644
--- a/pkgs/by-name/ya/yabai/package.nix
+++ b/pkgs/by-name/ya/yabai/package.nix
@@ -53,6 +53,11 @@ stdenv.mkDerivation (finalAttrs: {
   # `xcrun clang`. Collapse it to the host arch and use plain `clang`, since the
   # scripting addition (arm64e) is compiled in preBuild with the unwrapped clang,
   # which needs the SDK/clang/CUPS include paths passed explicitly.
+  #
+  # `-Wl,-no_uuid` is attached to BUILD_FLAGS, which upstream uses only for the
+  # main binary, whose LC_UUID is otherwise non-deterministic. The scripting
+  # addition must keep its LC_UUID, as dyld refuses to dlopen a Mach-O that
+  # lacks one, preventing the scripting addition from injecting.
   postPatch =
     let
       arch = stdenv.hostPlatform.darwinArch;
@@ -65,13 +70,12 @@ stdenv.mkDerivation (finalAttrs: {
         "-isystem ${lib.getDev cups}/include"
         "-F$(SDKROOT)/System/Library/Frameworks"
         "-L$(SDKROOT)/usr/lib"
-        "-Wl,-no_uuid"
       ];
     in
     ''
       substituteInPlace makefile \
         --replace-fail "-arch x86_64 -arch arm64e" "-arch ${archSA}" \
-        --replace-fail "-arch x86_64 -arch arm64" "-arch ${arch}" \
+        --replace-fail "-arch x86_64 -arch arm64" "-arch ${arch} -Wl,-no_uuid" \
         --replace-fail 'xcrun clang' 'clang ${clangFlags}'
     '';
 
