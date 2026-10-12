From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/48] tg-timer: rely on Python environment splicing
Date: Mon, 12 Oct 2026 05:03:32 +0000
Message-ID: <573073.patch.96584b7058e2@nixpkgs.nixlore.dev>
In-Reply-To: <573073@nixpkgs.nixlore.dev>
References: <573073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573073/commits/96584b7058e2a98297e7dea7518209d12b9b663c
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tg/tg-timer/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tg/tg-timer/package.nix b/pkgs/by-name/tg/tg-timer/package.nix
index 08a842132ce0..0a004b9a1795 100644
--- a/pkgs/by-name/tg/tg-timer/package.nix
+++ b/pkgs/by-name/tg/tg-timer/package.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     wrapGAppsHook3
     autoreconfHook
     pkg-config
-    (python3.pythonOnBuildForHost.withPackages (p: [
+    (python3.withPackages (p: [
       p.numpy
       p.matplotlib
       p.libtfr
