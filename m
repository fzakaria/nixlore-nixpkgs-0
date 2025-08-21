From: "Dionysis Grigoropoulos" <dgrig@erethon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nix: Add option to auto vacuum the Nix DB
Date: Thu, 21 Aug 2025 00:23:37 +0000
Message-ID: <435438.patch.6ac37e1994aa@nixpkgs.nixlore.dev>
In-Reply-To: <435438@nixpkgs.nixlore.dev>
References: <435438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435438/commits/6ac37e1994aa29d526190816b5ed981bd6f2c033
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sergei Trofimovich <slyich@gmail.com>
---
 nixos/modules/services/system/nix-daemon.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/system/nix-daemon.nix b/nixos/modules/services/system/nix-daemon.nix
index 2c4769da5764..d93775370bd9 100644
--- a/nixos/modules/services/system/nix-daemon.nix
+++ b/nixos/modules/services/system/nix-daemon.nix
@@ -165,6 +165,14 @@ in
         '';
       };
 
+      vacuumDB = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          Vacuum /nix/var/nix/db/db.sqlite before starting the Nix daemon.
+        '';
+      };
+
       # Environment variables for running Nix.
       envVars = lib.mkOption {
         type = lib.types.attrs;
@@ -215,7 +223,8 @@ in
         pkgs.util-linux
         config.programs.ssh.package
       ]
-      ++ lib.optionals cfg.distributedBuilds [ pkgs.gzip ];
+      ++ lib.optionals cfg.distributedBuilds [ pkgs.gzip ]
+      ++ lib.optionals cfg.vacuumDB [ pkgs.sqlite ];
 
       environment =
         cfg.envVars
@@ -233,6 +242,9 @@ in
         LimitNOFILE = 1048576;
         Delegate = "yes";
         DelegateSubgroup = "supervisor";
+      }
+      // lib.optionalAttrs cfg.vacuumDB {
+        ExecStartPre = "-${lib.getBin pkgs.sqlite}/bin/sqlite3 /nix/var/nix/db/db.sqlite VACUUM";
       };
 
       restartTriggers = [ config.environment.etc."nix/nix.conf".source ];
