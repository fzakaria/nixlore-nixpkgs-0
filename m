From: "octoclonius" <25781800+octoclonius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix pihole-ftl-setup-script.nix to use piholePackage
Date: Sat, 06 Sep 2025 18:12:08 +0000
Message-ID: <440729.patch.83d194899432@nixpkgs.nixlore.dev>
In-Reply-To: <440729@nixpkgs.nixlore.dev>
References: <440729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440729/commits/83d194899432b435c257df1d9072c8ee3f1f02e3
X-GitHub-Login: octoclonius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/pihole-ftl-setup-script.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/pihole-ftl-setup-script.nix b/nixos/modules/services/networking/pihole-ftl-setup-script.nix
index e5d0644c2f82..fd6d54f0dd8f 100644
--- a/nixos/modules/services/networking/pihole-ftl-setup-script.nix
+++ b/nixos/modules/services/networking/pihole-ftl-setup-script.nix
@@ -6,7 +6,7 @@
 }:
 
 let
-  pihole = pkgs.pihole;
+  pihole = cfg.piholePackage;
   makePayload =
     list:
     builtins.toJSON {
