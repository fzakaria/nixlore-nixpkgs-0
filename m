From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moonlight-qt: Drop libplacebo override
Date: Fri, 13 Nov 2026 11:54:07 +0000
Message-ID: <587629.patch.6817e5579026@nixpkgs.nixlore.dev>
In-Reply-To: <587629@nixpkgs.nixlore.dev>
References: <587629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587629/commits/6817e55790264b38ee15c3910709c220b7843ff8
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No longer needed after libplacebo version bump
---
 pkgs/by-name/mo/moonlight-qt/package.nix | 22 +---------------------
 1 file changed, 1 insertion(+), 21 deletions(-)

diff --git a/pkgs/by-name/mo/moonlight-qt/package.nix b/pkgs/by-name/mo/moonlight-qt/package.nix
index 67f4cc684d7d..8a2a8b8c22b1 100644
--- a/pkgs/by-name/mo/moonlight-qt/package.nix
+++ b/pkgs/by-name/mo/moonlight-qt/package.nix
@@ -22,26 +22,6 @@
   nix-update-script,
 }:
 
-let
-  # Moonlight-qt 6.2.0's MoltenVK renderer requires libplacebo's scRGB support,
-  # which is not in any release yet.
-  # Reuse the same libplacebo revision as upstream's macOS builds, see
-  # https://github.com/moonlight-stream/moonlight-qt-deps
-  # Remove this override once libplacebo provides PL_COLOR_TRC_SCRGB.
-  libplacebo' =
-    if stdenv.hostPlatform.isDarwin then
-      libplacebo.overrideAttrs (prev: {
-        version = "7.360.1-unstable-2026-10-01";
-        src = prev.src.override {
-          tag = null;
-          rev = "92b5ac6db79f4d680eb656692f7bf51e9606f42a";
-          hash = "sha256-cYX2Hn7I8zWz7yvHyvmlpC+YmoCMqD7ZJQktYp9MJhM=";
-        };
-      })
-    else
-      libplacebo;
-in
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "moonlight-qt";
   version = "6.2.0";
@@ -72,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     SDL2_ttf
     ffmpeg
     libopus
-    libplacebo'
+    libplacebo
     qt6.qtdeclarative
     qt6.qtsvg
     openssl
