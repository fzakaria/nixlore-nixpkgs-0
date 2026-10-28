From: "Alexis Williams" <alexis@typedr.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] music-assistant: update option format of Avahi module
Date: Wed, 28 Oct 2026 16:10:38 +0000
Message-ID: <580111.patch.c28aa790d4e5@nixpkgs.nixlore.dev>
In-Reply-To: <580111@nixpkgs.nixlore.dev>
References: <580111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580111/commits/c28aa790d4e5d89c1f83496ea4f7b4ec664a2790
X-GitHub-Login: typedrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/music-assistant.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/audio/music-assistant.nix b/nixos/modules/services/audio/music-assistant.nix
index 2855bffdac80..bd94175bad85 100644
--- a/nixos/modules/services/audio/music-assistant.nix
+++ b/nixos/modules/services/audio/music-assistant.nix
@@ -12,6 +12,7 @@ let
     mkEnableOption
     mkOption
     mkPackageOption
+    mkDefault
     types
     ;
 
@@ -153,9 +154,10 @@ in
       avahi = lib.mkIf (lib.elem "airplay_receiver" cfg.providers) {
         enable = true;
         openFirewall = lib.mkIf cfg.openFirewall true;
-        publish = {
-          enable = true;
-          userServices = true;
+        settings.publish = {
+          disable-publishing = false;
+          disable-user-service-publishing = false;
+          publish-addresses = true;
         };
       };
 
