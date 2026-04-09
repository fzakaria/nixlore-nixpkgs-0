From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] percona-xtrabackup_8_0: drop as it's EOL soon
Date: Thu, 09 Apr 2026 19:35:53 +0000
Message-ID: <508412.patch.1de69f5ef78f@nixpkgs.nixlore.dev>
In-Reply-To: <508412@nixpkgs.nixlore.dev>
References: <508412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508412/commits/1de69f5ef78f97b1d678078c0972cc02403e4ccb
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It reaches it's EOL before the NixOS 26.05 release, so drop as release
preperation.
---
 pkgs/tools/backup/percona-xtrabackup/8_0.nix     | 16 ----------------
 pkgs/tools/backup/percona-xtrabackup/default.nix |  3 ---
 pkgs/top-level/aliases.nix                       |  3 ++-
 pkgs/top-level/all-packages.nix                  |  1 -
 4 files changed, 2 insertions(+), 21 deletions(-)
 delete mode 100644 pkgs/tools/backup/percona-xtrabackup/8_0.nix

diff --git a/pkgs/tools/backup/percona-xtrabackup/8_0.nix b/pkgs/tools/backup/percona-xtrabackup/8_0.nix
deleted file mode 100644
index 5136aed309df..000000000000
--- a/pkgs/tools/backup/percona-xtrabackup/8_0.nix
+++ /dev/null
@@ -1,16 +0,0 @@
-{ callPackage, ... }@args:
-
-callPackage ./generic.nix (
-  args
-  // {
-    version = "8.0.35-34";
-    hash = "sha256-DqjDBLSQqlWazWJjdb+n7RwqSe/OMlZI2ca/JNTX2W8=";
-
-    # includes https://github.com/Percona-Lab/libkmip.git
-    fetchSubmodules = true;
-
-    extraPatches = [
-      ./abi-check.patch
-    ];
-  }
-)
diff --git a/pkgs/tools/backup/percona-xtrabackup/default.nix b/pkgs/tools/backup/percona-xtrabackup/default.nix
index 9fd2e627c17e..59c66c979333 100644
--- a/pkgs/tools/backup/percona-xtrabackup/default.nix
+++ b/pkgs/tools/backup/percona-xtrabackup/default.nix
@@ -1,7 +1,4 @@
 pkgs: {
-  percona-xtrabackup_8_0 = pkgs.callPackage ./8_0.nix {
-    boost = pkgs.boost177;
-  };
   percona-xtrabackup_8_4 = pkgs.callPackage ./8_4.nix { };
   percona-xtrabackup = pkgs.percona-xtrabackup_8_4;
 }
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index cf98ae37ccc7..a34be7c1d642 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1583,9 +1583,10 @@ mapAliases {
   pell = throw "'pell' has been removed as it is unused and unmaintained upstream"; # Added 2025-12-18
   pentablet-driver = throw "'pentablet-driver' has been renamed to/replaced by 'xp-pen-g430-driver'"; # Converted to throw 2025-10-27
   perceptual-diff = throw "perceptual-diff was removed due to numerous vulnerabilities in freeimage"; # Added 2025-10-23
+  percona-server_8_0 = throw "'percona-server_8_0' reaches end of life on 2026-04-30 and has been removed. Use 'percona-server_8_4'"; # Added 2026-04-09
   percona-server_innovation = throw "'percona-server_innovation' has been renamed to/replaced by 'percona-server'"; # Converted to throw 2025-10-27
   percona-server_lts = throw "'percona-server_lts' has been renamed to/replaced by 'percona-server'"; # Converted to throw 2025-10-27
-  percona-server_8_0 = throw "'percona-server_8_0' reaches end of life on 2026-04-30 and has been removed. Use 'percona-server_8_4'"; # Added 2026-04-09
+  percona-xtrabackup_8_0 = throw "'percona-xtrabackup_8_0' reaches end of life on 2026-04-30 and has been removed. Use 'percona-xtrabackup_8_4'"; # Added 2026-04-09
   percona-xtrabackup_innovation = throw "'percona-xtrabackup_innovation' has been renamed to/replaced by 'percona-xtrabackup'"; # Converted to throw 2025-10-27
   percona-xtrabackup_lts = throw "'percona-xtrabackup_lts' has been renamed to/replaced by 'percona-xtrabackup'"; # Converted to throw 2025-10-27
   peruse = throw "'peruse' has been removed as it depends on KDE Gear 5, which has reached EOL"; # Added 2025-08-20
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 48c0acb01b13..36a404c33690 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3132,7 +3132,6 @@ with pkgs;
     percona-server
     ;
   inherit (import ../tools/backup/percona-xtrabackup pkgs)
-    percona-xtrabackup_8_0
     percona-xtrabackup_8_4
     percona-xtrabackup
     ;
