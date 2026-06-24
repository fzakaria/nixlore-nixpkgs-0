From: =?utf-8?q?Gabriel_N=C3=BCtzi?= <gnuetzi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdm: add warning for missing 'defaultSession' if GDM takes fallback path
Date: Wed, 24 Jun 2026 22:19:13 +0000
Message-ID: <535088.patch.75360df9d6f4@nixpkgs.nixlore.dev>
In-Reply-To: <535088@nixpkgs.nixlore.dev>
References: <535088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535088/commits/75360df9d6f4b3a8bcf12e78f6baeb762ffce30b
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/display-managers/gdm.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/display-managers/gdm.nix b/nixos/modules/services/display-managers/gdm.nix
index b10c60436919..0c00f87d5029 100644
--- a/nixos/modules/services/display-managers/gdm.nix
+++ b/nixos/modules/services/display-managers/gdm.nix
@@ -200,7 +200,22 @@ in
 
   config = lib.mkIf cfg.enable {
 
-    warnings = lib.optional config.services.pulseaudio.enable "Support for Pulseaudio + gdm will be removed in NixOS 26.11";
+    warnings =
+      lib.optional config.services.pulseaudio.enable "Support for Pulseaudio + gdm will be removed in NixOS 26.11"
+      ++
+        lib.optional
+          (
+            defaultSessionName == null
+            && !(lib.elem "gnome" config.services.displayManager.sessionData.sessionNames)
+          )
+          ''
+            GDM is enabled but `services.displayManager.defaultSession` is not set, and no GNOME
+            session is installed. GDM falls back to launching gnome-session, which will fail with
+            "Session never registered, failing" and return you to the login screen.
+
+            Set services.displayManager.defaultSession to one of:
+                ${lib.concatStringsSep ", " config.services.displayManager.sessionData.sessionNames}
+          '';
 
     services.xserver.displayManager.lightdm.enable = false;
 
