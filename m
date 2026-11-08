From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ejabberd: configure to use proper system directories
Date: Sun, 08 Nov 2026 02:58:35 +0000
Message-ID: <584810.patch.616982253978@nixpkgs.nixlore.dev>
In-Reply-To: <584810@nixpkgs.nixlore.dev>
References: <584810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584810/commits/6169822539784e7312ece530d2c56bb4e4109488
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ej/ejabberd/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ej/ejabberd/package.nix b/pkgs/by-name/ej/ejabberd/package.nix
index bfbb59929f59..b64bacf1a615 100644
--- a/pkgs/by-name/ej/ejabberd/package.nix
+++ b/pkgs/by-name/ej/ejabberd/package.nix
@@ -192,6 +192,8 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   configureFlags = [
+    "--sysconfdir=/etc"
+    "--localstatedir=/var"
     (lib.enableFeature withMysql "mysql")
     (lib.enableFeature withPgsql "pgsql")
     (lib.enableFeature withSqlite "sqlite")
@@ -205,6 +207,12 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optional withSqlite "--with-sqlite3=${sqlite.dev}";
 
+  installFlags = [
+    "ETCDIR=${placeholder "out"}/etc/ejabberd"
+    "SPOOLDIR=$(TMPDIR)/spool"
+    "LOGDIR=$(TMPDIR)/log"
+  ];
+
   enableParallelBuilding = true;
 
   postPatch = ''
