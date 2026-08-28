From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsStatic.pgbouncer: fix build
Date: Fri, 28 Aug 2026 18:20:04 +0000
Message-ID: <557464.patch.26323889bc13@nixpkgs.nixlore.dev>
In-Reply-To: <557464@nixpkgs.nixlore.dev>
References: <557464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557464/commits/26323889bc13072983fefe3397fdc57563b106d8
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pgbouncer/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pg/pgbouncer/package.nix b/pkgs/by-name/pg/pgbouncer/package.nix
index 9f982e2aa6ae..c2922a667cd9 100644
--- a/pkgs/by-name/pg/pgbouncer/package.nix
+++ b/pkgs/by-name/pg/pgbouncer/package.nix
@@ -10,6 +10,7 @@
   pandoc,
   systemd,
   nixosTests,
+  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -31,9 +32,9 @@ stdenv.mkDerivation (finalAttrs: {
     openssl
     c-ares
   ]
-  ++ lib.optional stdenv.hostPlatform.isLinux systemd;
+  ++ lib.optional systemdSupport systemd;
   enableParallelBuilding = true;
-  configureFlags = lib.optional stdenv.hostPlatform.isLinux "--with-systemd";
+  configureFlags = lib.optional systemdSupport "--with-systemd";
 
   passthru.tests = {
     pgbouncer = nixosTests.pgbouncer;
