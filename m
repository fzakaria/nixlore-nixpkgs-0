From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/22] nixos/xserver: partially apply removePrefix
Date: Mon, 20 Jul 2026 14:35:27 +0000
Message-ID: <543869.patch.a4c143739a7f@nixpkgs.nixlore.dev>
In-Reply-To: <543869@nixpkgs.nixlore.dev>
References: <543869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543869/commits/a4c143739a7f949eae3b469f748020079482ef37
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/xserver.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
index e939931f8139..81823a6b7588 100644
--- a/nixos/modules/services/x11/xserver.nix
+++ b/nixos/modules/services/x11/xserver.nix
@@ -55,10 +55,12 @@ let
       ;
   };
 
+  removeDriverPrefix = removePrefix "xf86-video-";
+
   # Map video driver names to driver packages. FIXME: move into card-specific modules.
   videoDrivers =
     mapAttrs' (name: value: {
-      name = removePrefix "xf86-video-" value.pname;
+      name = removeDriverPrefix value.pname;
       value = {
         modules = [ value ];
       };
@@ -466,7 +468,7 @@ in
         ];
         relatedPackages = mapAttrsToList (name: value: {
           path = [ name ];
-          title = removePrefix "xf86-video-" value.pname;
+          title = removeDriverPrefix value.pname;
         }) knownVideoDriverPackages;
 
         description = ''
