From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/48] nixos/activation-script: use 'or false' for nix.enable read
Date: Tue, 07 Apr 2026 21:43:22 +0000
Message-ID: <507740.patch.153b074f705c@nixpkgs.nixlore.dev>
In-Reply-To: <507740@nixpkgs.nixlore.dev>
References: <507740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507740/commits/153b074f705ca7d36c01d2192a80b8ea32633084
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

activation-script.nix conditionally adds nix store GC root based on
config.nix.enable, defined in config/nix.nix.
---
 nixos/modules/system/activation/activation-script.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/activation/activation-script.nix b/nixos/modules/system/activation/activation-script.nix
index 338fc1911c01..974a5e01296d 100644
--- a/nixos/modules/system/activation/activation-script.nix
+++ b/nixos/modules/system/activation/activation-script.nix
@@ -278,7 +278,7 @@ in
       "D /var/empty 0555 root root -"
       "h /var/empty - - - - +i"
     ]
-    ++ lib.optionals config.nix.enable [
+    ++ lib.optionals (config.nix.enable or false) [
       # Prevent the current configuration from being garbage-collected.
       "d /nix/var/nix/gcroots -"
       "L+ /nix/var/nix/gcroots/current-system - - - - /run/current-system"
