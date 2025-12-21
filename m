From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] xfce.thunar: Enable introspection conditionally
Date: Sun, 21 Dec 2025 14:51:29 +0000
Message-ID: <472972.patch.cb6bb0aa45c0@nixpkgs.nixlore.dev>
In-Reply-To: <472972@nixpkgs.nixlore.dev>
References: <472972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472972/commits/cb6bb0aa45c047a4abbde8f649f80388945f4c0e
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assuming this is a fallout from efbd153c406e00dd3f300e2a91c686509c6896d5.
---
 pkgs/desktops/xfce/core/thunar/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/desktops/xfce/core/thunar/default.nix b/pkgs/desktops/xfce/core/thunar/default.nix
index 777a87e487cf..23a09c001a41 100644
--- a/pkgs/desktops/xfce/core/thunar/default.nix
+++ b/pkgs/desktops/xfce/core/thunar/default.nix
@@ -16,7 +16,10 @@
   pcre2,
   xfce4-panel,
   xfconf,
-  withIntrospection ? false,
+  withIntrospection ?
+    lib.meta.availableOn stdenv.hostPlatform gobject-introspection
+    && stdenv.hostPlatform.emulatorAvailable buildPackages,
+  buildPackages,
   gobject-introspection,
 }:
 
