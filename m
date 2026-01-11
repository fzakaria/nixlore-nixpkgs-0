From: "Majiir Paktu" <majiir@nabaal.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/shadow: add HOME_MODE option
Date: Sun, 11 Jan 2026 20:47:30 +0000
Message-ID: <479143.patch.6e1c3aeb6469@nixpkgs.nixlore.dev>
In-Reply-To: <479143@nixpkgs.nixlore.dev>
References: <479143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479143/commits/6e1c3aeb6469b558b6dde087194f4609478ca094
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The UMASK default is 077 in order to ensure privacy for newly created
home directories. But since pam_umask has never been enabled, the
effective default for file creation is actually 022. By explicitly
configuring HOME_MODE, we can correct the UMASK default to match what
users have come to expect.
---
 nixos/modules/programs/shadow.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/shadow.nix b/nixos/modules/programs/shadow.nix
index 12c9a84333bf..2ab47ddabdfd 100644
--- a/nixos/modules/programs/shadow.nix
+++ b/nixos/modules/programs/shadow.nix
@@ -74,6 +74,12 @@ in
               ];
             };
 
+            HOME_MODE = lib.mkOption {
+              description = "The mode for new home directories.";
+              default = "077";
+              type = lib.types.str;
+            };
+
             SYS_UID_MIN = lib.mkOption {
               description = "Range of user IDs used for the creation of system users by useradd or newusers.";
               default = 400;
@@ -138,10 +144,9 @@ in
               type = lib.types.str;
             };
 
-            # Ensure privacy for newly created home directories.
             UMASK = lib.mkOption {
               description = "The file mode creation mask is initialized to this value.";
-              default = "077";
+              default = "022";
               type = lib.types.str;
             };
           };
