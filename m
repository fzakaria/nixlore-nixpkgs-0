From: "Stephen Huan" <stephen.huan@cgdct.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] backintime: fix missing crontab
Date: Fri, 13 Mar 2026 02:19:43 +0000
Message-ID: <499443.patch.f555ddafda99@nixpkgs.nixlore.dev>
In-Reply-To: <499443@nixpkgs.nixlore.dev>
References: <499443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499443/commits/f555ddafda99194b033ba4a2b93c3415fef6c53c
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/backintime-common/package.nix | 10 ++++++++++
 pkgs/by-name/ba/backintime-qt/package.nix     |  1 +
 2 files changed, 11 insertions(+)

diff --git a/pkgs/by-name/ba/backintime-common/package.nix b/pkgs/by-name/ba/backintime-common/package.nix
index bff2db1cff81..dea598c1c77a 100644
--- a/pkgs/by-name/ba/backintime-common/package.nix
+++ b/pkgs/by-name/ba/backintime-common/package.nix
@@ -10,6 +10,9 @@
   openssh,
   sshfs-fuse,
   encfs,
+  which,
+  ps,
+  gnugrep,
 }:
 
 let
@@ -57,8 +60,15 @@ stdenv.mkDerivation rec {
     substituteInPlace configure \
       --replace-fail "/.." "" \
       --replace-fail "share/backintime" "${python'.sitePackages}/backintime"
+
     substituteInPlace "backintime" "backintime-askpass" \
       --replace-fail "share" "${python'.sitePackages}"
+
+    substituteInPlace "schedule.py" \
+      --replace-fail "'crontab'" "'${cron}/bin/crontab'" \
+      --replace-fail "'which'" "'${lib.getExe which}'" \
+      --replace-fail "'ps'" "'${lib.getExe ps}'" \
+      --replace-fail "'grep'" "'${lib.getExe gnugrep}'" \
   '';
 
   dontAddPrefix = true;
diff --git a/pkgs/by-name/ba/backintime-qt/package.nix b/pkgs/by-name/ba/backintime-qt/package.nix
index f6fda4423672..e0298467f411 100644
--- a/pkgs/by-name/ba/backintime-qt/package.nix
+++ b/pkgs/by-name/ba/backintime-qt/package.nix
@@ -16,6 +16,7 @@ let
     ps: with ps; [
       pyqt6
       backintime-common
+      keyring
       packaging
     ]
   );
