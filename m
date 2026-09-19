From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "jellyfin-desktop: fix video playback"
Date: Sat, 19 Sep 2026 07:07:04 +0000
Message-ID: <564804.patch.fa0ba36c06d1@nixpkgs.nixlore.dev>
In-Reply-To: <564804@nixpkgs.nixlore.dev>
References: <564804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564804/commits/fa0ba36c06d1c7cec60a3e997e1867c269f2354d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 52d502602a07a4d5fe3201733dbf99ef35396cef.

The workaround is not needed anymore, since commit
42cfbb8ab7cf8bf2a446395125328393067addb4 ("qt6: 6.11.1 -> 6.11.2").

(cherry picked from commit 52140733ff402b12cbb4c6308bba26c973d5ed5c)
---
 pkgs/by-name/je/jellyfin-desktop/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/je/jellyfin-desktop/package.nix b/pkgs/by-name/je/jellyfin-desktop/package.nix
index 4a2c0f1251aa..0c62dc24ed2d 100644
--- a/pkgs/by-name/je/jellyfin-desktop/package.nix
+++ b/pkgs/by-name/je/jellyfin-desktop/package.nix
@@ -63,8 +63,6 @@ stdenv.mkDerivation (finalAttrs: {
   qtWrapperArgs = [
     "--set QT_STYLE_OVERRIDE Fusion"
     "--set NIX_SSL_CERT_FILE ${cacert}/etc/ssl/certs/ca-bundle.crt"
-    # Disable hardware acceleration to fix severe flickering in video playback.
-    "--set-default QTWEBENGINE_FORCE_USE_GBM 0"
   ];
 
   postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
