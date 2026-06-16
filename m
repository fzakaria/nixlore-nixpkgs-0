From: "hadal84" <hadal84@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] byedpi: add platform support for darwin
Date: Tue, 16 Jun 2026 23:35:00 +0000
Message-ID: <532501.patch.09dda2be9d64@nixpkgs.nixlore.dev>
In-Reply-To: <532501@nixpkgs.nixlore.dev>
References: <532501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532501/commits/09dda2be9d649318c04912c2e7a9642c6335dad3
X-GitHub-Login: hadal84
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current installPhase for byedpi can easily be evaluated on Darwin
without any modifications.
---
 pkgs/by-name/by/byedpi/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/by/byedpi/package.nix b/pkgs/by-name/by/byedpi/package.nix
index 83c7ac8538a4..5237da5b7995 100644
--- a/pkgs/by-name/by/byedpi/package.nix
+++ b/pkgs/by-name/by/byedpi/package.nix
@@ -30,8 +30,11 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/hufrea/byedpi";
     changelog = "https://github.com/hufrea/byedpi/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ averyanalex ];
-    platforms = with lib.platforms; linux ++ windows;
+    maintainers = with lib.maintainers; [
+      averyanalex
+      hadal84
+    ];
+    platforms = with lib.platforms; linux ++ windows ++ darwin;
     mainProgram = "ciadpi";
   };
 })
