From: "kalishxern" <yasirfiksi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unixodbcDrivers.sqlite: fix installPhase race condition
Date: Wed, 07 Oct 2026 09:01:29 +0000
Message-ID: <571224.patch.866a1e00565e@nixpkgs.nixlore.dev>
In-Reply-To: <571224@nixpkgs.nixlore.dev>
References: <571224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571224/commits/866a1e00565e7eca0970eb1c8ee35cc8d5bebc46
X-GitHub-Login: kalishxern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/unixODBCDrivers/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/unixODBCDrivers/default.nix b/pkgs/development/libraries/unixODBCDrivers/default.nix
index 5b1c363f26ea..536ba94d00bd 100644
--- a/pkgs/development/libraries/unixODBCDrivers/default.nix
+++ b/pkgs/development/libraries/unixODBCDrivers/default.nix
@@ -144,14 +144,15 @@
       "--with-sqlite3=${sqlite.dev}"
     ];
 
-    installTargets = [ "install-3" ];
+    enableParallelInstalling = false;
 
-    # move libraries to $out/lib where they're expected to be
-    postInstall = ''
+    # Will not be automatically created by the makefile
+    preInstall = ''
       mkdir -p "$out/lib"
-      mv "$out"/*.* "$out/lib"
     '';
 
+    installTargets = [ "install-3" ];
+
     # see the top of the file for an explanation
     passthru = {
       fancyName = "SQLite";
