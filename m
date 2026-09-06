From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snipe-it: 8.4.1 -> 8.7.2
Date: Sun, 06 Sep 2026 20:06:24 +0000
Message-ID: <560666.patch.44f211161c71@nixpkgs.nixlore.dev>
In-Reply-To: <560666@nixpkgs.nixlore.dev>
References: <560666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560666/commits/44f211161c71e686822bc7d65592a12b9635ce36
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hardcoded `-P <port>` argument to mariadb lead to permission denied
errors, because it was no longer connecting to MariaDB over the unix socket.
See upstream PR: https://github.com/grokability/snipe-it/pull/19558

Fixes: https://github.com/NixOS/nixpkgs/issues/552187 (CVE-2026-19579)
Fixes: https://github.com/NixOS/nixpkgs/issues/542109 (CVE-2026-55479, CVE-2026-55476, CVE-2026-55516, CVE-2026-55466, CVE-2026-55481, CVE-2026-55843, CVE-2026-55515, CVE-2026-55464, CVE-2026-55461, CVE-2026-55452, CVE-2026-55474, CVE-2026-55460, CVE-2026-55475, CVE-2026-55478, CVE-2026-54329, CVE-2026-55469, CVE-2026-55472, CVE-2026-55462)
Fixes: https://github.com/NixOS/nixpkgs/issues/539900 (CVE-2026-48492)
Fixes: https://github.com/NixOS/nixpkgs/issues/539888 (CVE-2026-55542)
Fixes: https://github.com/NixOS/nixpkgs/issues/529813 (CVE-2026-48507)
(cherry picked from commit c0052ade7751982f4e0c4d2d82e16c8482321034)
---
 nixos/modules/services/web-apps/snipe-it.nix  |  1 +
 ...restoration-when-using-a-unix-socket.patch | 27 +++++++++++++++++++
 pkgs/by-name/sn/snipe-it/package.nix          | 10 ++++---
 3 files changed, 35 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/sn/snipe-it/0001-Fix-backup-restoration-when-using-a-unix-socket.patch

diff --git a/nixos/modules/services/web-apps/snipe-it.nix b/nixos/modules/services/web-apps/snipe-it.nix
index 818aea70a039..315b30c9ced9 100644
--- a/nixos/modules/services/web-apps/snipe-it.nix
+++ b/nixos/modules/services/web-apps/snipe-it.nix
@@ -341,6 +341,7 @@ in
       APP_URL = cfg.appURL;
       DB_HOST = db.host;
       DB_PORT = db.port;
+      DB_SOCKET = lib.mkIf db.createLocally "/run/mysqld/mysqld.sock";
       DB_DATABASE = db.name;
       DB_USERNAME = db.user;
       DB_PASSWORD._secret = db.passwordFile;
diff --git a/pkgs/by-name/sn/snipe-it/0001-Fix-backup-restoration-when-using-a-unix-socket.patch b/pkgs/by-name/sn/snipe-it/0001-Fix-backup-restoration-when-using-a-unix-socket.patch
new file mode 100644
index 000000000000..4c96ea586f29
--- /dev/null
+++ b/pkgs/by-name/sn/snipe-it/0001-Fix-backup-restoration-when-using-a-unix-socket.patch
@@ -0,0 +1,27 @@
+From 8c04235655a79f9b39003e49ea3bfa921e42e371 Mon Sep 17 00:00:00 2001
+From: Marie Ramlow <me@nycode.dev>
+Date: Wed, 26 Aug 2026 17:16:42 +0200
+Subject: [PATCH] Fix backup restoration when using a unix socket
+
+---
+ app/Console/Commands/RestoreFromBackup.php | 4 +++-
+ 1 file changed, 3 insertions(+), 1 deletion(-)
+
+diff --git a/app/Console/Commands/RestoreFromBackup.php b/app/Console/Commands/RestoreFromBackup.php
+index ba5d9aa8df..f449420cc5 100644
+--- a/app/Console/Commands/RestoreFromBackup.php
++++ b/app/Console/Commands/RestoreFromBackup.php
+@@ -510,7 +510,9 @@ class RestoreFromBackup extends Command
+             ' --batch '.
+             ' --binary-mode '.
+             ' -u '.escapeshellarg($connectionConfig['username']).' '.
+-            ' -P '.escapeshellarg($connectionConfig['port']).' '.
++            (empty($connectionConfig['unix_socket'])
++                ? ' -P '.escapeshellarg($connectionConfig['port'])
++                : ' -S '.escapeshellarg($connectionConfig['unix_socket'])). ' '.
+             escapeshellarg($connectionConfig['database']), // yanked -p since we pass via ENV
+             [0 => ['pipe', 'r'], 1 => ['pipe', 'w'], 2 => ['pipe', 'w']],
+             $pipes,
+-- 
+2.55.0
+
diff --git a/pkgs/by-name/sn/snipe-it/package.nix b/pkgs/by-name/sn/snipe-it/package.nix
index 3040580084b4..04ccf8e01703 100644
--- a/pkgs/by-name/sn/snipe-it/package.nix
+++ b/pkgs/by-name/sn/snipe-it/package.nix
@@ -12,16 +12,20 @@ let
 in
 php.buildComposerProject2 (finalAttrs: {
   pname = "snipe-it";
-  version = "8.4.1";
+  version = "8.7.2";
+
+  patches = [
+    ./0001-Fix-backup-restoration-when-using-a-unix-socket.patch
+  ];
 
   src = fetchFromGitHub {
     owner = "grokability";
     repo = "snipe-it";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SSz0bFhspS3c5z0+mpub6gIqiMwzJ/5YfzPs9NdClCo=";
+    hash = "sha256-ND/Et3zRhD4axNNfaq4MW4sLj3634VhnDdAtZUxnEJU=";
   };
 
-  vendorHash = "sha256-crHl0CU5nf1SuXWf2O4tDLiNW1T7ku5cfNXjeNE6bDw=";
+  vendorHash = "sha256-9mihxUDylADJCbLSxVj+qHfT8BW6rO2qjRzhGQJT0jM=";
 
   postInstall = ''
     snipe_it_out="$out/share/php/snipe-it"
