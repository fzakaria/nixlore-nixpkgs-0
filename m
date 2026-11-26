From: "Antonio Yang" <yanganto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/3proxy: use systemd LoadCredential with DynamicUser for usersFile
Date: Thu, 26 Nov 2026 13:05:42 +0000
Message-ID: <593612.patch.0b01fba3a136@nixpkgs.nixlore.dev>
In-Reply-To: <593612@nixpkgs.nixlore.dev>
References: <593612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593612/commits/0b01fba3a136174ce24f1bbf43abd62f5504934d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Use systemd's LoadCredential to provide the 3proxy password file to the
  service when running with DynamicUser enabled.  Such that we avoid permission
  issues when the password file is not directly readable by the dynamically
  assigned service user.
- Update NixOS test to verify when the password file only readable by root.

(cherry picked from commit 5891ed38acbe1c3c6cc6556aaccf470212ab8bb0)
---
 nixos/modules/services/networking/3proxy.nix | 12 ++++++++++--
 nixos/tests/3proxy.nix                       | 11 ++++++++---
 2 files changed, 18 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/networking/3proxy.nix b/nixos/modules/services/networking/3proxy.nix
index 8531b41553bc..a3af8222a9a1 100644
--- a/nixos/modules/services/networking/3proxy.nix
+++ b/nixos/modules/services/networking/3proxy.nix
@@ -368,7 +368,9 @@ in
           lib.mapAttrsToList (name: value: "${name} ${value}") cfg.resolution.nsrecord
         )}
 
-        ${lib.optionalString (cfg.usersFile != null) ''users $"${cfg.usersFile}"''}
+        ${lib.optionalString (
+          cfg.usersFile != null
+        ) ''users $"/run/credentials/3proxy.service/3proxy.passwd"''}
 
         ${lib.concatMapStringsSep "\n" (service: ''
           auth ${lib.concatStringsSep " " service.auth}
@@ -410,9 +412,15 @@ in
         StateDirectory = "3proxy";
         ExecStart = "${pkg}/bin/3proxy ${cfg.confFile}";
         Restart = "on-failure";
+      }
+      // lib.optionalAttrs (cfg.usersFile != null) {
+        LoadCredential = "3proxy.passwd:${cfg.usersFile}";
       };
     };
   };
 
-  meta.maintainers = with lib.maintainers; [ misuzu ];
+  meta.maintainers = with lib.maintainers; [
+    misuzu
+    yanganto
+  ];
 }
diff --git a/nixos/tests/3proxy.nix b/nixos/tests/3proxy.nix
index c888f16f8e1d..35f0c75bcf97 100644
--- a/nixos/tests/3proxy.nix
+++ b/nixos/tests/3proxy.nix
@@ -119,11 +119,12 @@
             }
           ];
         };
+        systemd.tmpfiles.rules = [
+          "f /etc/3proxy.passwd 0400 root root - admin:CR:$1$.GUV4Wvk$WnEVQtaqutD9.beO5ar1W/"
+        ];
         services._3proxy = {
           enable = true;
-          usersFile = pkgs.writeText "3proxy.passwd" ''
-            admin:CR:$1$.GUV4Wvk$WnEVQtaqutD9.beO5ar1W/
-          '';
+          usersFile = "/etc/3proxy.passwd";
           services = [
             {
               type = "admin";
@@ -183,6 +184,10 @@
         "${pkgs.wget}/bin/wget -e use_proxy=yes -e http_proxy=http://192.168.0.3:3128 -S -O /dev/null http://127.0.0.1:9999"
     )
 
+    # 3proxy.passwd is owned by root and is not directly accessible to the service account.
+    peer3.succeed("test -f /etc/3proxy.passwd")
+    peer3.succeed("test \"$(stat -c '%U:%G:%a' /etc/3proxy.passwd)\" = 'root:root:400'")
+
     peer3.wait_for_unit("3proxy.service")
     peer3.wait_for_open_port(9999)
 
