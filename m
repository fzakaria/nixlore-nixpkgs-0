From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/noctalia: Add freedesktop sound theme dep
Date: Sun, 27 Sep 2026 18:21:44 +0000
Message-ID: <567586.patch.9ef5a9556be6@nixpkgs.nixlore.dev>
In-Reply-To: <567586@nixpkgs.nixlore.dev>
References: <567586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567586/commits/9ef5a9556be64f12f6e41ed40e1d5b466e9d0a0e
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed for 5.2.0 release, only a runtime dep so we don't add it to the
package
---
 nixos/modules/programs/wayland/noctalia.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/wayland/noctalia.nix b/nixos/modules/programs/wayland/noctalia.nix
index 8230bb71f9e1..ee0505fe7f67 100644
--- a/nixos/modules/programs/wayland/noctalia.nix
+++ b/nixos/modules/programs/wayland/noctalia.nix
@@ -33,7 +33,13 @@ in
   config = lib.mkIf cfg.enable (
     lib.mkMerge [
       {
-        environment.systemPackages = [ cfg.package ];
+        environment.systemPackages = [
+          cfg.package
+        ];
+
+        # Needed to add the freedesktop sound theme
+        # It's only a runtime dependency for noctalia, so it's not made a package dependency.
+        xdg.sounds.enable = true;
 
         systemd.user.services.noctalia = lib.mkIf cfg.systemd.enable {
           description = "Noctalia Wayland desktop shell";
