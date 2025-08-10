From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] Revert "kdePackages.kamoso: mark broken for now"
Date: Sun, 10 Aug 2025 10:36:56 +0000
Message-ID: <432489.patch.9b14ad21ab06@nixpkgs.nixlore.dev>
In-Reply-To: <432489@nixpkgs.nixlore.dev>
References: <432489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432489/commits/9b14ad21ab065f90c2c82aeca314a71776d6c5b7
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 2eb349d2f5c98bb4ce6bc628c6c985312b2bd640.

Reverting on staging-next since we have new enough gstreamer now.
---
 pkgs/kde/gear/kamoso/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/kde/gear/kamoso/default.nix b/pkgs/kde/gear/kamoso/default.nix
index a760428ae134..f6d841900521 100644
--- a/pkgs/kde/gear/kamoso/default.nix
+++ b/pkgs/kde/gear/kamoso/default.nix
@@ -15,7 +15,4 @@ mkKdeDerivation {
   preFixup = ''
     qtWrapperArgs+=(--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0")
   '';
-
-  # requires newer GStreamer
-  meta.broken = true;
 }
