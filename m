From: "XYenon" <i@xyenon.bid>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/94] odamex: remove cpptrace override
Date: Sun, 01 Mar 2026 11:33:17 +0000
Message-ID: <495495.patch.3ddc091936aa@nixpkgs.nixlore.dev>
In-Reply-To: <495495@nixpkgs.nixlore.dev>
References: <495495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495495/commits/3ddc091936aa603ee62d49bbea0fb52967632818
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/od/odamex/package.nix | 11 +----------
 1 file changed, 1 insertion(+), 10 deletions(-)

diff --git a/pkgs/by-name/od/odamex/package.nix b/pkgs/by-name/od/odamex/package.nix
index 8811c7ce19ac..23415fd3ff41 100644
--- a/pkgs/by-name/od/odamex/package.nix
+++ b/pkgs/by-name/od/odamex/package.nix
@@ -41,15 +41,6 @@
   withWayland ? stdenv.hostPlatform.isLinux,
 }:
 
-let
-  # TODO: remove when this is resolved, likely at the next cpptrace bump
-  cpptrace' = cpptrace.overrideAttrs {
-    # tests are failing on darwin
-    # https://hydra.nixos.org/build/310535948
-    doCheck = !stdenv.hostPlatform.isDarwin;
-  };
-in
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "odamex";
   version = "12.1.0";
@@ -77,7 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
     SDL2
     SDL2_mixer
     SDL2_net
-    cpptrace'
+    cpptrace
     curl
     expat
     fltk
