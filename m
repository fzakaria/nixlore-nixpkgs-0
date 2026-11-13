From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencomposite: restrict platforms to linux
Date: Fri, 13 Nov 2026 05:56:27 +0000
Message-ID: <587524.patch.73d6937a34c5@nixpkgs.nixlore.dev>
In-Reply-To: <587524@nixpkgs.nixlore.dev>
References: <587524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587524/commits/73d6937a34c50fd03a755fad72c6c8d5a81a9ca1
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/op/opencomposite/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opencomposite/package.nix b/pkgs/by-name/op/opencomposite/package.nix
index 6a05be08e1c8..70ad070f8ad6 100644
--- a/pkgs/by-name/op/opencomposite/package.nix
+++ b/pkgs/by-name/op/opencomposite/package.nix
@@ -6,7 +6,6 @@
   lib,
   libGL,
   nix-update-script,
-  openxr-loader,
   python3,
   stdenv,
   vulkan-headers,
@@ -62,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://gitlab.com/znixian/OpenOVR";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ Scrumplex ];
-    # This can realistically only work on systems that support OpenXR Loader
-    inherit (openxr-loader.meta) platforms;
+    # Upstream supports Windows and Linux only
+    platforms = lib.platforms.linux;
   };
 })
