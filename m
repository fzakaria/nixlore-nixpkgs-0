From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 53/90] nixos/slurm: `types.str` -> `types.path` for path options
Date: Sat, 11 Oct 2025 08:16:16 +0000
Message-ID: <450933.patch.aacfded2c722@nixpkgs.nixlore.dev>
In-Reply-To: <450933@nixpkgs.nixlore.dev>
References: <450933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450933/commits/aacfded2c722722e7dc5ddbac9a2a00b36fc4a23
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/computing/slurm/slurm.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/computing/slurm/slurm.nix b/nixos/modules/services/computing/slurm/slurm.nix
index 4d01d4533f67..3b069fa23e02 100644
--- a/nixos/modules/services/computing/slurm/slurm.nix
+++ b/nixos/modules/services/computing/slurm/slurm.nix
@@ -108,7 +108,7 @@ in
         };
 
         storagePassFile = lib.mkOption {
-          type = with lib.types; nullOr str;
+          type = with lib.types; nullOr path;
           default = null;
           description = ''
             Path to file with database password. The content of this will be used to
@@ -230,7 +230,7 @@ in
       };
 
       stateSaveLocation = lib.mkOption {
-        type = lib.types.str;
+        type = lib.types.path;
         default = "/var/spool/slurmctld";
         description = ''
           Directory into which the Slurm controller, slurmctld, saves its state.
@@ -260,7 +260,7 @@ in
       mpi = {
         PmixCliTmpDirBase = lib.mkOption {
           default = "/tmp/pmix";
-          type = lib.types.str;
+          type = lib.types.path;
           description = ''
             Base path for PMIx temporary files.
           '';
