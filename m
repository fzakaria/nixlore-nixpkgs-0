From: "Salva HG" <salva.hg@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/oo7: enable pam module for passwd
Date: Wed, 22 Jul 2026 00:00:10 +0000
Message-ID: <544377.patch.f36a759fc057@nixpkgs.nixlore.dev>
In-Reply-To: <544377@nixpkgs.nixlore.dev>
References: <544377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544377/commits/f36a759fc057298aa719590a2210449dd086b137
X-GitHub-Login: salva09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This enables the service to update the keyring's login pasword whenever the user's password is updated
---
 nixos/modules/services/desktops/oo7.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/desktops/oo7.nix b/nixos/modules/services/desktops/oo7.nix
index 0c71553cf6b9..0ab15761118c 100644
--- a/nixos/modules/services/desktops/oo7.nix
+++ b/nixos/modules/services/desktops/oo7.nix
@@ -23,7 +23,10 @@ in
     };
 
     security = {
-      pam.services.login.oo7.enable = true;
+      pam.services = {
+        login.oo7.enable = true;
+        passwd.oo7.enable = true;
+      };
 
       wrappers.oo7-daemon = {
         owner = "root";
