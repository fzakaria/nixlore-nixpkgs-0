From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 58/90] nixos/moosefs: `types.str` -> `types.path` for path options
Date: Sat, 11 Oct 2025 08:16:21 +0000
Message-ID: <450933.patch.67d922325e9d@nixpkgs.nixlore.dev>
In-Reply-To: <450933@nixpkgs.nixlore.dev>
References: <450933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450933/commits/67d922325e9d0112ad480665ee06624f4a6ddf61
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/network-filesystems/moosefs.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/network-filesystems/moosefs.nix b/nixos/modules/services/network-filesystems/moosefs.nix
index f2f0d403c8a9..64350788853b 100644
--- a/nixos/modules/services/network-filesystems/moosefs.nix
+++ b/nixos/modules/services/network-filesystems/moosefs.nix
@@ -142,7 +142,7 @@ in
             freeformType = settingsFormat.type;
 
             options.DATA_PATH = lib.mkOption {
-              type = lib.types.str;
+              type = lib.types.path;
               default = "/var/lib/mfs";
               description = "Directory for storing master metadata.";
             };
@@ -159,7 +159,7 @@ in
             freeformType = settingsFormat.type;
 
             options.DATA_PATH = lib.mkOption {
-              type = lib.types.str;
+              type = lib.types.path;
               default = "/var/lib/mfs";
               description = "Directory for storing metalogger data.";
             };
@@ -178,7 +178,7 @@ in
         };
 
         hdds = lib.mkOption {
-          type = with lib.types; listOf str;
+          type = with lib.types; listOf path;
           default = null;
           description = "Mount points used by chunkserver for data storage (see mfshdd.cfg).";
           example = [
@@ -192,7 +192,7 @@ in
             freeformType = settingsFormat.type;
 
             options.DATA_PATH = lib.mkOption {
-              type = lib.types.str;
+              type = lib.types.path;
               default = "/var/lib/mfs";
               description = "Directory for lock files and other runtime data.";
             };
