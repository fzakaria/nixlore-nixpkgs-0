From: "Dafitt" <dafitt@posteo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/asterisk: allow merging confFiles definitions
Date: Sat, 07 Nov 2026 11:21:00 +0000
Message-ID: <584388.patch.e4add585fffd@nixpkgs.nixlore.dev>
In-Reply-To: <584388@nixpkgs.nixlore.dev>
References: <584388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584388/commits/e4add585fffdf56b86e6855cb2ed8694501b5257
X-GitHub-Login: dafitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/asterisk.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/asterisk.nix b/nixos/modules/services/networking/asterisk.nix
index 8cba5bcf6fbc..bb4c5396afff 100644
--- a/nixos/modules/services/networking/asterisk.nix
+++ b/nixos/modules/services/networking/asterisk.nix
@@ -84,7 +84,7 @@ in
 
       confFiles = lib.mkOption {
         default = { };
-        type = lib.types.attrsOf lib.types.str;
+        type = lib.types.attrsOf lib.types.lines;
         example = lib.literalExpression ''
           {
             "extensions.conf" = '''
