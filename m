From: "Tom Oostveen" <tomoostveen.06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/forgejo: allow extra arguments to service commands
Date: Thu, 28 May 2026 21:42:29 +0000
Message-ID: <525363.patch.fa445833bf8d@nixpkgs.nixlore.dev>
In-Reply-To: <525363@nixpkgs.nixlore.dev>
References: <525363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525363/commits/fa445833bf8db5366cb9f1c379108cbe2f9b6419
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My usecase is passing `--skip-repo-archives --skip-package-data` to
`forgejo dump` to reduce archive size. Added it to the `forgejo web`
command for good measure.
---
 nixos/modules/services/misc/forgejo.nix | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/forgejo.nix b/nixos/modules/services/misc/forgejo.nix
index 6834ca2008ea..b56ea9b3ac10 100644
--- a/nixos/modules/services/misc/forgejo.nix
+++ b/nixos/modules/services/misc/forgejo.nix
@@ -162,6 +162,13 @@ in
         description = "Group under which Forgejo runs.";
       };
 
+      extraArgs = mkOption {
+        type = types.listOf types.str;
+        default = [ ];
+        example = [ "--verbose" ];
+        description = "List of extra arguments passed to the `forgejo web` command.";
+      };
+
       database = {
         type = mkOption {
           type = types.enum [
@@ -298,6 +305,13 @@ in
             {manpage}`tmpfiles.d(5)`.
           '';
         };
+
+        extraArgs = mkOption {
+          type = types.listOf types.str;
+          default = [ ];
+          example = [ "--skip-repo-archives" ];
+          description = "List of extra arguments passed to the `forgejo dump` command.";
+        };
       };
 
       lfs = {
@@ -737,7 +751,9 @@ in
         User = cfg.user;
         Group = cfg.group;
         WorkingDirectory = cfg.stateDir;
-        ExecStart = "${exe} web --pid /run/forgejo/forgejo.pid";
+        ExecStart =
+          "${exe} web --pid /run/forgejo/forgejo.pid"
+          + optionalString (cfg.extraArgs != [ ]) " ${lib.strings.escapeShellArgs cfg.extraArgs}";
         Restart = "always";
         # Runtime directory and mode
         RuntimeDirectory = "forgejo";
@@ -835,7 +851,8 @@ in
         User = cfg.user;
         ExecStart =
           "${exe} dump --type ${cfg.dump.type}"
-          + optionalString (cfg.dump.file != null) " --file ${cfg.dump.file}";
+          + optionalString (cfg.dump.file != null) " --file ${cfg.dump.file}"
+          + optionalString (cfg.dump.extraArgs != [ ]) " ${lib.strings.escapeShellArgs cfg.dump.extraArgs}";
         WorkingDirectory = cfg.dump.backupDir;
       };
     };
