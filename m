From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] dolphin-emu{,-primehack}: fix build with __structuredAttrs
Date: Wed, 21 Oct 2026 15:35:54 +0000
Message-ID: <576892.patch.9d114dde4705@nixpkgs.nixlore.dev>
In-Reply-To: <576892@nixpkgs.nixlore.dev>
References: <576892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576892/commits/9d114dde4705425f5eb1c936c918190984a82b67
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dolphin-emu/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/do/dolphin-emu/package.nix b/pkgs/by-name/do/dolphin-emu/package.nix
index eb7ede9c5c6f..acff57856602 100644
--- a/pkgs/by-name/do/dolphin-emu/package.nix
+++ b/pkgs/by-name/do/dolphin-emu/package.nix
@@ -154,6 +154,8 @@ stdenv.mkDerivation (
     variantInfo = variantTable.${dolphinVariant} finalAttrs;
   in
   {
+    __structuredAttrs = true;
+
     inherit (variantInfo)
       pname
       version
@@ -271,7 +273,10 @@ stdenv.mkDerivation (
     dontWrapGApps = true;
 
     qtWrapperArgs = lib.optionals stdenv.hostPlatform.isLinux [
-      "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ vulkan-loader ]}"
+      "--prefix"
+      "LD_LIBRARY_PATH"
+      ":"
+      (lib.makeLibraryPath [ vulkan-loader ])
     ];
 
     preFixup = ''
