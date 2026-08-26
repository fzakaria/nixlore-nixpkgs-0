From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos/fail2ban: derive socket `listenStreams` from settings
Date: Wed, 26 Aug 2026 11:50:01 +0000
Message-ID: <556710.patch.24b6ed521ae6@nixpkgs.nixlore.dev>
In-Reply-To: <556710@nixpkgs.nixlore.dev>
References: <556710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556710/commits/24b6ed521ae68e31995e18ba6eeb3b1997a9a944
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/fail2ban.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
index 214a9c1da378..7ab1f4fa49e1 100644
--- a/nixos/modules/services/security/fail2ban.nix
+++ b/nixos/modules/services/security/fail2ban.nix
@@ -413,10 +413,17 @@ in
         ProtectControlGroups = true;
       };
     };
-    systemd.sockets.fail2ban.wantedBy = [
-      "sockets.target"
-      "fail2ban.service"
-    ];
+
+    systemd.sockets.fail2ban = {
+      wantedBy = [
+        "sockets.target"
+        "fail2ban.service"
+      ];
+      listenStreams = [
+        ""
+        cfg.daemonSettings.Definition.socket
+      ];
+    };
 
     # Defaults for the daemon settings
     services.fail2ban.daemonSettings.Definition = {
