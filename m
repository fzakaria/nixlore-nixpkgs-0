From: "Ragr3n" <robin@ragren.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/borgmatic: improved repository options
Date: Sun, 08 Mar 2026 21:17:05 +0000
Message-ID: <498026.patch.22b423b713ce@nixpkgs.nixlore.dev>
In-Reply-To: <498026@nixpkgs.nixlore.dev>
References: <498026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498026/commits/22b423b713ced59d69c5208daa388a1294cfbb66
X-GitHub-Login: Ragr3n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed the label option which is not required by borgmatic and added freeformType = settingsFormat.type to allow for more flexible repository definitions (fixes #483610)
---
 nixos/modules/services/backup/borgmatic.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/backup/borgmatic.nix b/nixos/modules/services/backup/borgmatic.nix
index d2d2bcbd7f84..6e7fe6acb09f 100644
--- a/nixos/modules/services/backup/borgmatic.nix
+++ b/nixos/modules/services/backup/borgmatic.nix
@@ -69,6 +69,7 @@ let
   repository =
     with lib.types;
     submodule {
+      freeformType = settingsFormat.type;
       options = {
         path = lib.mkOption {
           type = str;
@@ -76,12 +77,6 @@ let
             Path to the repository
           '';
         };
-        label = lib.mkOption {
-          type = str;
-          description = ''
-            Label to the repository
-          '';
-        };
       };
     };
   cfgType =
@@ -119,7 +114,7 @@ let
           example = [
             {
               path = "ssh://user@backupserver/./sourcehostname.borg";
-              label = "backupserver";
+              encryption = "repokey-blake2";
             }
             {
               path = "/mnt/backup";
