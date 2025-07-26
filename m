From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] postfix-tlspol: adopt package and module
Date: Sat, 26 Jul 2025 20:27:15 +0000
Message-ID: <428692.patch.3856b699f322@nixpkgs.nixlore.dev>
In-Reply-To: <428692@nixpkgs.nixlore.dev>
References: <428692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428692/commits/3856b699f3221dce6285b6dfe3d49ca7edccaa86
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e6445e42fa4e24b9a2d4657cb2b0a2ac15a3d01c)
---
 nixos/modules/services/mail/postfix-tlspol.nix | 2 ++
 pkgs/by-name/po/postfix-tlspol/package.nix     | 5 ++++-
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/mail/postfix-tlspol.nix b/nixos/modules/services/mail/postfix-tlspol.nix
index 71501e25d949..e7104d79b4fe 100644
--- a/nixos/modules/services/mail/postfix-tlspol.nix
+++ b/nixos/modules/services/mail/postfix-tlspol.nix
@@ -24,6 +24,8 @@ let
 in
 
 {
+  meta.maintainers = pkgs.postfix-tlspol.meta.maintainers;
+
   options.services.postfix-tlspol = {
     enable = mkEnableOption "postfix-tlspol";
 
diff --git a/pkgs/by-name/po/postfix-tlspol/package.nix b/pkgs/by-name/po/postfix-tlspol/package.nix
index 17622fcf2592..6a9ccca72fa6 100644
--- a/pkgs/by-name/po/postfix-tlspol/package.nix
+++ b/pkgs/by-name/po/postfix-tlspol/package.nix
@@ -32,7 +32,10 @@ buildGoModule rec {
     description = "Lightweight MTA-STS + DANE/TLSA resolver and TLS policy server for Postfix, prioritizing DANE.";
     homepage = "https://github.com/Zuplu/postfix-tlspol";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ valodim ];
+    maintainers = with lib.maintainers; [
+      hexa
+      valodim
+    ];
     mainProgram = "postfix-tlspol";
   };
 }
