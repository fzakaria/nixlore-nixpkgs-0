From: "zzbaron" <zzbarona@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] akonadi: set MYSQLD_EXECUTABLE in extraCmakeFlags for mysql backend
Date: Mon, 19 Jan 2026 07:39:04 +0000
Message-ID: <481566.patch.998403fdd75d@nixpkgs.nixlore.dev>
In-Reply-To: <481566@nixpkgs.nixlore.dev>
References: <481566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481566/commits/998403fdd75d2714c3a5a4c561aacb8afd0070ab
X-GitHub-Login: ZZBaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/akonadi/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/kde/gear/akonadi/default.nix b/pkgs/kde/gear/akonadi/default.nix
index 1b84ee1212f0..a6a162b23bb1 100644
--- a/pkgs/kde/gear/akonadi/default.nix
+++ b/pkgs/kde/gear/akonadi/default.nix
@@ -31,6 +31,7 @@ mkKdeDerivation {
   ]
   ++ lib.optionals (backend == "mysql") [
     "-DMYSQLD_SCRIPTS_PATH=${lib.getBin mariadb}/bin"
+    "-DMYSQLD_EXECUTABLE=${lib.getBin mariadb}/bin/mariadbd"
   ]
   ++ lib.optionals (backend == "postgres") [
     "-DPOSTGRES_PATH=${lib.getBin libpq}/bin"
