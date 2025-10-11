From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 61/90] nixos/tarsnap: `types.str` -> `types.path` for path options
Date: Sat, 11 Oct 2025 08:16:24 +0000
Message-ID: <450933.patch.8d58fab1ec40@nixpkgs.nixlore.dev>
In-Reply-To: <450933@nixpkgs.nixlore.dev>
References: <450933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450933/commits/8d58fab1ec40808013ba1ecd97be66103b2af284
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/tarsnap.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/backup/tarsnap.nix b/nixos/modules/services/backup/tarsnap.nix
index 83edd0df3316..621920268e20 100644
--- a/nixos/modules/services/backup/tarsnap.nix
+++ b/nixos/modules/services/backup/tarsnap.nix
@@ -43,7 +43,7 @@ in
       package = lib.mkPackageOption pkgs "tarsnap" { };
 
       keyfile = lib.mkOption {
-        type = lib.types.str;
+        type = lib.types.path;
         default = "/root/tarsnap.key";
         description = ''
           The keyfile which associates this machine with your tarsnap
@@ -76,7 +76,7 @@ in
             {
               options = {
                 keyfile = lib.mkOption {
-                  type = lib.types.str;
+                  type = lib.types.path;
                   default = gcfg.keyfile;
                   defaultText = lib.literalExpression "config.${opt.keyfile}";
                   description = ''
