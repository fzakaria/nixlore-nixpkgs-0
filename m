From: =?utf-8?q?Andr=C3=A9_Schr=C3=B6der?= <andre.schroeder@andresco.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/umurmur: fix settings type
Date: Mon, 15 Sep 2025 10:56:08 +0000
Message-ID: <443123.patch.b2942cbeb7d5@nixpkgs.nixlore.dev>
In-Reply-To: <443123@nixpkgs.nixlore.dev>
References: <443123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443123/commits/b2942cbeb7d5e14217d53765a44afce7f89a2645
X-GitHub-Login: schra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/umurmur.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/umurmur.nix b/nixos/modules/services/networking/umurmur.nix
index 9cceebe8aec1..8a821534c585 100644
--- a/nixos/modules/services/networking/umurmur.nix
+++ b/nixos/modules/services/networking/umurmur.nix
@@ -53,14 +53,14 @@ in
             let
               valueType =
                 with lib.types;
-                oneOf [
+                (attrsOf (oneOf [
                   bool
                   int
                   float
                   str
                   path
-                  (listOf (attrsOf valueType))
-                ]
+                  (listOf valueType)
+                ]))
                 // {
                   description = "uMurmur config value";
                 };
