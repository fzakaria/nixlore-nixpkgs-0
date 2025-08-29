From: "micash" <micash_545@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fmt
Date: Fri, 29 Aug 2025 17:48:27 +0000
Message-ID: <438333.patch.9efda09bd0d4@nixpkgs.nixlore.dev>
In-Reply-To: <438333@nixpkgs.nixlore.dev>
References: <438333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438333/commits/9efda09bd0d4bd24b79cf7f2b667816a06647c5f
X-GitHub-Login: micash545
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/forgejo.nix | 5 ++---
 nixos/modules/services/misc/gitea.nix   | 5 ++---
 2 files changed, 4 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/misc/forgejo.nix b/nixos/modules/services/misc/forgejo.nix
index 17389cf1e64a..b7d5bd302662 100644
--- a/nixos/modules/services/misc/forgejo.nix
+++ b/nixos/modules/services/misc/forgejo.nix
@@ -286,8 +286,7 @@ in
             "log"
             "index"
           ];
-          apply = x:
-            concatStringsSep " " (map (v: "--skip-${v}") (if isList x then x else [ x ]));
+          apply = x: concatStringsSep " " (map (v: "--skip-${v}") (if isList x then x else [ x ]));
           description = ''
             Exclude data from dump.
           '';
@@ -853,7 +852,7 @@ in
         ExecStart =
           "${exe} dump --type ${cfg.dump.type}"
           + optionalString (cfg.dump.file != null) " --file ${cfg.dump.file}"
-          + optionalString (cfg.dump.skip != []) " ${cfg.dump.skip}";
+          + optionalString (cfg.dump.skip != [ ]) " ${cfg.dump.skip}";
         WorkingDirectory = cfg.dump.backupDir;
       };
     };
diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
index eabbce6b8d27..eb5ef4984674 100644
--- a/nixos/modules/services/misc/gitea.nix
+++ b/nixos/modules/services/misc/gitea.nix
@@ -323,8 +323,7 @@ in
             "log"
             "index"
           ];
-          apply = x:
-            concatStringsSep " " (map (v: "--skip-${v}") (if isList x then x else [ x ]));
+          apply = x: concatStringsSep " " (map (v: "--skip-${v}") (if isList x then x else [ x ]));
           description = ''
             Exclude data from dump.
           '';
@@ -1042,7 +1041,7 @@ in
         ExecStart =
           "${exe} dump --type ${cfg.dump.type}"
           + optionalString (cfg.dump.file != null) " --file ${cfg.dump.file}"
-          + optionalString (cfg.dump.skip != []) " ${cfg.dump.skip}";
+          + optionalString (cfg.dump.skip != [ ]) " ${cfg.dump.skip}";
         WorkingDirectory = cfg.dump.backupDir;
       };
     };
