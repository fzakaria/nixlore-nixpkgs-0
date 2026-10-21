From: "yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snipe-it: 8.7.2 -> 8.8.1
Date: Wed, 21 Oct 2026 21:52:46 +0000
Message-ID: <577044.patch.045fb3e7a149@nixpkgs.nixlore.dev>
In-Reply-To: <577044@nixpkgs.nixlore.dev>
References: <577044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577044/commits/045fb3e7a14915e6fb198618420fa9fd7546b697
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/grokability/snipe-it/releases/tag/v8.8.1
(cherry picked from commit 6e926f0e53bce0517a300272c3d3a210874dec22)
---
 ...restoration-when-using-a-unix-socket.patch | 27 -------------------
 pkgs/by-name/sn/snipe-it/package.nix          | 10 +++----
 2 files changed, 3 insertions(+), 34 deletions(-)
 delete mode 100644 pkgs/by-name/sn/snipe-it/0001-Fix-backup-restoration-when-using-a-unix-socket.patch

diff --git a/pkgs/by-name/sn/snipe-it/0001-Fix-backup-restoration-when-using-a-unix-socket.patch b/pkgs/by-name/sn/snipe-it/0001-Fix-backup-restoration-when-using-a-unix-socket.patch
deleted file mode 100644
index 4c96ea586f29..000000000000
--- a/pkgs/by-name/sn/snipe-it/0001-Fix-backup-restoration-when-using-a-unix-socket.patch
+++ /dev/null
@@ -1,27 +0,0 @@
-From 8c04235655a79f9b39003e49ea3bfa921e42e371 Mon Sep 17 00:00:00 2001
-From: Marie Ramlow <me@nycode.dev>
-Date: Wed, 26 Aug 2026 17:16:42 +0200
-Subject: [PATCH] Fix backup restoration when using a unix socket
-
----
- app/Console/Commands/RestoreFromBackup.php | 4 +++-
- 1 file changed, 3 insertions(+), 1 deletion(-)
-
-diff --git a/app/Console/Commands/RestoreFromBackup.php b/app/Console/Commands/RestoreFromBackup.php
-index ba5d9aa8df..f449420cc5 100644
---- a/app/Console/Commands/RestoreFromBackup.php
-+++ b/app/Console/Commands/RestoreFromBackup.php
-@@ -510,7 +510,9 @@ class RestoreFromBackup extends Command
-             ' --batch '.
-             ' --binary-mode '.
-             ' -u '.escapeshellarg($connectionConfig['username']).' '.
--            ' -P '.escapeshellarg($connectionConfig['port']).' '.
-+            (empty($connectionConfig['unix_socket'])
-+                ? ' -P '.escapeshellarg($connectionConfig['port'])
-+                : ' -S '.escapeshellarg($connectionConfig['unix_socket'])). ' '.
-             escapeshellarg($connectionConfig['database']), // yanked -p since we pass via ENV
-             [0 => ['pipe', 'r'], 1 => ['pipe', 'w'], 2 => ['pipe', 'w']],
-             $pipes,
--- 
-2.55.0
-
diff --git a/pkgs/by-name/sn/snipe-it/package.nix b/pkgs/by-name/sn/snipe-it/package.nix
index 04ccf8e01703..e84786615ea2 100644
--- a/pkgs/by-name/sn/snipe-it/package.nix
+++ b/pkgs/by-name/sn/snipe-it/package.nix
@@ -12,20 +12,16 @@ let
 in
 php.buildComposerProject2 (finalAttrs: {
   pname = "snipe-it";
-  version = "8.7.2";
-
-  patches = [
-    ./0001-Fix-backup-restoration-when-using-a-unix-socket.patch
-  ];
+  version = "8.8.1";
 
   src = fetchFromGitHub {
     owner = "grokability";
     repo = "snipe-it";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ND/Et3zRhD4axNNfaq4MW4sLj3634VhnDdAtZUxnEJU=";
+    hash = "sha256-+MSyC6zCHaewI8rxCEIe4wqYcyIgrPTuLCFCot9Gi1M=";
   };
 
-  vendorHash = "sha256-9mihxUDylADJCbLSxVj+qHfT8BW6rO2qjRzhGQJT0jM=";
+  vendorHash = "sha256-i+cvAMsMptwZU2qDw4Qq+2KXWJIAVUAH1njVn2debdw=";
 
   postInstall = ''
     snipe_it_out="$out/share/php/snipe-it"
