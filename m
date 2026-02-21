From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/guix: make example compatible with pure eval
Date: Sat, 21 Feb 2026 10:48:14 +0000
Message-ID: <492722.patch.4ad69690dc8d@nixpkgs.nixlore.dev>
In-Reply-To: <492722@nixpkgs.nixlore.dev>
References: <492722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492722/commits/4ad69690dc8de434ef966975fe5eb71ac93263ec
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/guix/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/guix/default.nix b/nixos/modules/services/misc/guix/default.nix
index 7aa6448e8b85..d631488cb123 100644
--- a/nixos/modules/services/misc/guix/default.nix
+++ b/nixos/modules/services/misc/guix/default.nix
@@ -168,12 +168,14 @@ in
         '';
         example = lib.literalExpression ''
           options.services.guix.substituters.authorizedKeys.default ++ [
-            (builtins.fetchurl {
+            (pkgs.fetchurl {
               url = "https://guix.example.com/signing-key.pub";
+              hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
             })
 
-            (builtins.fetchurl {
+            (pkgs.fetchurl {
               url = "https://guix.example.org/static/signing-key.pub";
+              hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
             })
           ]
         '';
