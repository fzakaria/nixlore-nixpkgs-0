From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 64/75] nixos/stalwart-mail: builtins.foldl -> lib.last
Date: Mon, 22 Sep 2025 23:31:47 +0000
Message-ID: <445357.patch.7e27c54b812b@nixpkgs.nixlore.dev>
In-Reply-To: <445357@nixpkgs.nixlore.dev>
References: <445357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445357/commits/7e27c54b812b2da073da02aa41033d9c99bdcac5
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/stalwart-mail.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/mail/stalwart-mail.nix b/nixos/modules/services/mail/stalwart-mail.nix
index d9d6e119d9f3..523799b86c83 100644
--- a/nixos/modules/services/mail/stalwart-mail.nix
+++ b/nixos/modules/services/mail/stalwart-mail.nix
@@ -15,7 +15,7 @@ let
     let
       parseAddresses = listeners: lib.flatten (lib.mapAttrsToList (name: value: value.bind) listeners);
       splitAddress = addr: lib.splitString ":" addr;
-      extractPort = addr: lib.toInt (builtins.foldl' (a: b: b) "" (splitAddress addr));
+      extractPort = addr: lib.toInt (lib.last (splitAddress addr));
     in
     builtins.map (address: extractPort address) (parseAddresses listeners);
 
