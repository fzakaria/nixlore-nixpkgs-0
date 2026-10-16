From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lightdm: fix license
Date: Fri, 16 Oct 2026 12:37:21 +0000
Message-ID: <574825.patch.66d85f2912c5@nixpkgs.nixlore.dev>
In-Reply-To: <574825@nixpkgs.nixlore.dev>
References: <574825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574825/commits/66d85f2912c533bf274b0b8bb6e637dc6999a94c
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/li/lightdm/package.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/li/lightdm/package.nix b/pkgs/by-name/li/lightdm/package.nix
index 8008653160cf..1eb534c6ba11 100644
--- a/pkgs/by-name/li/lightdm/package.nix
+++ b/pkgs/by-name/li/lightdm/package.nix
@@ -142,14 +142,15 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/ubuntu/lightdm";
     description = "Cross-desktop display manager";
     platforms = lib.platforms.linux;
-    license = with lib.licenses; [
-      gpl3Plus
-      # and (
-      lgpl2Only
-      # or
-      lgpl3Only
-      # )
-    ];
+    license =
+      with lib.licenses;
+      AND [
+        gpl3Plus
+        (OR [
+          lgpl2Only
+          lgpl3Only
+        ])
+      ];
     teams = [ lib.teams.pantheon ];
   };
 })
