From: "Gliczy" <gliczy.h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] ppsspp: add update script
Date: Thu, 10 Dec 2026 00:00:37 +0000
Message-ID: <600103.patch.902d01c11b11@nixpkgs.nixlore.dev>
In-Reply-To: <600103@nixpkgs.nixlore.dev>
References: <600103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600103/commits/902d01c11b11821f958289719ec178c7de7b775b
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pp/ppsspp/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pp/ppsspp/package.nix b/pkgs/by-name/pp/ppsspp/package.nix
index b9eef3787789..c27469a58304 100644
--- a/pkgs/by-name/pp/ppsspp/package.nix
+++ b/pkgs/by-name/pp/ppsspp/package.nix
@@ -13,6 +13,7 @@
   libzip,
   makeDesktopItem,
   makeWrapper,
+  nix-update-script,
   pkg-config,
   python3,
   sdl3,
@@ -108,6 +109,8 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     homepage = "https://www.ppsspp.org/";
     description = "HLE Playstation Portable emulator, written in C++";
