From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mariadb: mark insecure
Date: Sun, 21 Jun 2026 16:40:49 +0000
Message-ID: <533963.patch.ed6b5db2f493@nixpkgs.nixlore.dev>
In-Reply-To: <533963@nixpkgs.nixlore.dev>
References: <533963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533963/commits/ed6b5db2f49311db3ae2ab54d3c3a6c9a5a4fbe3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/release-small.nix              |  1 -
 pkgs/servers/sql/mariadb/default.nix | 14 ++++++++++++++
 pkgs/top-level/release.nix           |  4 ----
 3 files changed, 14 insertions(+), 5 deletions(-)

diff --git a/nixos/release-small.nix b/nixos/release-small.nix
index 8db36109abf7..2c5b7a05215b 100644
--- a/nixos/release-small.nix
+++ b/nixos/release-small.nix
@@ -97,7 +97,6 @@ rec {
       imagemagick
       jdk
       linux
-      mariadb
       nginx
       nodejs
       openssh
diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
index 4f44473df795..18b723d53655 100644
--- a/pkgs/servers/sql/mariadb/default.nix
+++ b/pkgs/servers/sql/mariadb/default.nix
@@ -227,6 +227,20 @@ let
             thoughtpolice
           ];
           platforms = lib.platforms.all;
+          knownVulnerabilities = [
+            "CVE-2026-3494"
+            "CVE-2026-34303"
+            "CVE-2026-35549"
+            "CVE-2026-44168"
+            "CVE-2026-44169"
+            "CVE-2026-44170"
+            "CVE-2026-44171"
+            "CVE-2026-44172"
+            "CVE-2026-44173"
+            "CVE-2026-48163"
+            "CVE-2026-48165"
+            "CVE-2026-49261"
+          ];
         };
       };
 
diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index c8b59f37e0ae..0717e4438e5f 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -125,7 +125,6 @@ let
             jobs.ghc.x86_64-darwin
             jobs.git.x86_64-darwin
             jobs.go.x86_64-darwin
-            jobs.mariadb.x86_64-darwin
             jobs.nix.x86_64-darwin
             jobs.nixpkgs-review.x86_64-darwin
             jobs.nix-info.x86_64-darwin
@@ -167,7 +166,6 @@ let
             jobs.ghc.aarch64-darwin
             jobs.git.aarch64-darwin
             jobs.go.aarch64-darwin
-            jobs.mariadb.aarch64-darwin
             jobs.nix.aarch64-darwin
             jobs.nixpkgs-review.aarch64-darwin
             jobs.nix-info.aarch64-darwin
@@ -263,7 +261,6 @@ let
         jobs.nix-info.x86_64-darwin
         jobs.nix-info-tested.x86_64-darwin
         jobs.git.x86_64-darwin
-        jobs.mariadb.x86_64-darwin
         jobs.vim.x86_64-darwin
         jobs.inkscape.x86_64-darwin
         jobs.qt5.qtmultimedia.x86_64-darwin
@@ -289,7 +286,6 @@ let
         jobs.nix-info.aarch64-darwin
         jobs.nix-info-tested.aarch64-darwin
         jobs.git.aarch64-darwin
-        jobs.mariadb.aarch64-darwin
         jobs.vim.aarch64-darwin
         jobs.inkscape.aarch64-darwin
         jobs.qt5.qtmultimedia.aarch64-darwin
