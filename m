From: "n0099" <git@n0099.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/dovecot: split example value of `settings.protocols` for 2.3 and 2.4 in the eval warn of removed options `enable{Pop3,Imap,Lmtp}`
Date: Sun, 07 Jun 2026 13:59:26 +0000
Message-ID: <529144.patch.9d96e300537c@nixpkgs.nixlore.dev>
In-Reply-To: <529144@nixpkgs.nixlore.dev>
References: <529144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529144/commits/9d96e300537ccbe95ea7cb6cde310cdaef87221a
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://doc.dovecot.org/2.4.4/core/summaries/settings.html#protocols
https://doc.dovecot.org/2.3/settings/core/#core_setting-protocols
---
 nixos/modules/services/mail/dovecot.nix | 39 +++++++++++++++----------
 1 file changed, 24 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
index 2c00b3ee6529..e3091305c5c4 100644
--- a/nixos/modules/services/mail/dovecot.nix
+++ b/nixos/modules/services/mail/dovecot.nix
@@ -176,21 +176,30 @@ in
       "dovecot2"
       "modules"
     ] "Now need to use `environment.systemPackages` to load additional Dovecot modules")
-    (mkRemovedOptionModule [
-      "services"
-      "dovecot2"
-      "enablePop3"
-    ] "Set 'services.dovecot2.settings.protocols.pop3 = true/false;' instead.")
-    (mkRemovedOptionModule [
-      "services"
-      "dovecot2"
-      "enableImap"
-    ] "Set 'services.dovecot2.settings.protocols.imap = true/false;' instead.")
-    (mkRemovedOptionModule [
-      "services"
-      "dovecot2"
-      "enableLmtp"
-    ] "Set 'services.dovecot2.settings.protocols.lmtp = true/false;' instead.")
+    (mkRemovedOptionModule
+      [
+        "services"
+        "dovecot2"
+        "enablePop3"
+      ]
+      ''Use `services.dovecot2.settings.protocols = "pop3"` for Dovecot 2.3, `services.dovecot2.settings.protocols.pop3` for Dovecot 2.4.''
+    )
+    (mkRemovedOptionModule
+      [
+        "services"
+        "dovecot2"
+        "enableImap"
+      ]
+      ''Use `services.dovecot2.settings.protocols = "imap"` for Dovecot 2.3, `services.dovecot2.settings.protocols.imap` for Dovecot 2.4.''
+    )
+    (mkRemovedOptionModule
+      [
+        "services"
+        "dovecot2"
+        "enableLmtp"
+      ]
+      ''Use `services.dovecot2.settings.protocols = "lmtp"` for Dovecot 2.3, `services.dovecot2.settings.protocols.lmtp` for Dovecot 2.4.''
+    )
     (mkRemovedOptionModule [
       "services"
       "dovecot2"
