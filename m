From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mailman: update postfix config names
Date: Wed, 27 Aug 2025 17:57:00 +0000
Message-ID: <437602.patch.a97a8006a568@nixpkgs.nixlore.dev>
In-Reply-To: <437602@nixpkgs.nixlore.dev>
References: <437602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437602/commits/a97a8006a568c47636115bb000dc95e0f75aa2b5
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes:

	trace: Obsolete option `services.postfix.config' is used. It was renamed to `services.postfix.settings.main'.
---
 nixos/modules/services/mail/mailman.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/mail/mailman.nix b/nixos/modules/services/mail/mailman.nix
index 1b6dae4676e5..0cebc8254627 100644
--- a/nixos/modules/services/mail/mailman.nix
+++ b/nixos/modules/services/mail/mailman.nix
@@ -437,9 +437,9 @@ in
             for more info.
           '';
         }
-        (requirePostfixHash [ "config" "relay_domains" ] "postfix_domains")
-        (requirePostfixHash [ "config" "transport_maps" ] "postfix_lmtp")
-        (requirePostfixHash [ "config" "local_recipient_maps" ] "postfix_lmtp")
+        (requirePostfixHash [ "settings" "main" "relay_domains" ] "postfix_domains")
+        (requirePostfixHash [ "settings" "main" "transport_maps" ] "postfix_lmtp")
+        (requirePostfixHash [ "settings" "main" "local_recipient_maps" ] "postfix_lmtp")
       ]);
 
     users.users.mailman = {
