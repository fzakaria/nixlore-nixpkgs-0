From: "kuflierl" <41301536+kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] podofo{,0}: fix darwin build with std::from_chars polyform
Date: Sun, 18 Oct 2026 22:04:57 +0000
Message-ID: <575763.patch.f3f2cc43333e@nixpkgs.nixlore.dev>
In-Reply-To: <575763@nixpkgs.nixlore.dev>
References: <575763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575763/commits/f3f2cc43333e46d39ecce5f554f0df3e120e184a
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/podofo/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/podofo/package.nix b/pkgs/by-name/po/podofo/package.nix
index 3f33d14f1a86..11b770fe8a90 100644
--- a/pkgs/by-name/po/podofo/package.nix
+++ b/pkgs/by-name/po/podofo/package.nix
@@ -46,6 +46,9 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
   ];
 
+  # a hack to bypass an expectation for the apple clang compiler
+  env.CXXFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-D__apple_build_version__=17000000";
+
   cmakeFlags = [
     (lib.cmakeBool "PODOFO_BUILD_STATIC" stdenv.hostPlatform.isStatic)
     (lib.cmakeBool "CMAKE_BUILD_WITH_INSTALL_NAME_DIR" true)
@@ -66,7 +69,5 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       kuflierl
     ];
-    # last successful hydra build on darwin was in 2025
-    broken = stdenv.hostPlatform.isDarwin;
   };
 })
