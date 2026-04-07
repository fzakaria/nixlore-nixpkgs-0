From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] nixos/systemd: optionalAttrs for security.polkit.extraConfig set
Date: Tue, 07 Apr 2026 19:24:22 +0000
Message-ID: <507695.patch.87776128ad58@nixpkgs.nixlore.dev>
In-Reply-To: <507695@nixpkgs.nixlore.dev>
References: <507695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507695/commits/87776128ad58ab8a3381c646d637debf7205bad6
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd.nix sets security.polkit.extraConfig with a legacy polkit
rule (slated for removal with systemd 259.4). The option is defined
in security/polkit.nix. Wrap with optionalAttrs so systemd.nix works
without polkit.nix loaded.
---
 nixos/modules/system/boot/systemd.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 74c802880bfe..d63dc8ba8a5c 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -905,6 +905,17 @@ in
         ];
       };
     }
+    (lib.optionalAttrs (options ? security.polkit.extraConfig) {
+      # Remove with systemd 259.4
+      security.polkit.extraConfig = mkIf config.security.polkit.enable ''
+        polkit.addRule(function(action, subject) {
+            if (action.id == "org.freedesktop.machine1.register-machine" &&
+                subject.user != "root") {
+                return polkit.Result.AUTH_ADMIN_KEEP;
+            }
+        });
+      '';
+    })
     (lib.optionalAttrs (options ? services.logrotate) {
       services.logrotate.settings = {
         "/var/log/btmp" = mapAttrs (_: mkDefault) {
