From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] pam_pgsql: fix build
Date: Sun, 07 Dec 2025 17:34:50 +0000
Message-ID: <468735.patch.980b435b9299@nixpkgs.nixlore.dev>
In-Reply-To: <468735@nixpkgs.nixlore.dev>
References: <468735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468735/commits/980b435b9299d99268c17f31b0ff469832ea2af5
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pam_pgsql/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/pam_pgsql/package.nix b/pkgs/by-name/pa/pam_pgsql/package.nix
index 1d66101a7891..56d1a2a8d432 100644
--- a/pkgs/by-name/pa/pam_pgsql/package.nix
+++ b/pkgs/by-name/pa/pam_pgsql/package.nix
@@ -24,7 +24,9 @@ stdenv.mkDerivation {
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
+    libpq.pg_config
   ];
+
   buildInputs = [
     libgcrypt
     pam
@@ -33,7 +35,7 @@ stdenv.mkDerivation {
   ];
 
   meta = {
-    description = "Support to authenticate against PostgreSQL for PAM-enabled appliations";
+    description = "Support to authenticate against PostgreSQL for PAM-enabled applications";
     homepage = "https://github.com/pam-pgsql/pam-pgsql";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
