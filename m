From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] pam_pgsql: fix build
Date: Tue, 16 Dec 2025 23:54:11 +0000
Message-ID: <471493.patch.e8e09a177ee3@nixpkgs.nixlore.dev>
In-Reply-To: <471493@nixpkgs.nixlore.dev>
References: <471493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471493/commits/e8e09a177ee3db2d2677c8b45dabf977d2620f1e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 980b435b9299d99268c17f31b0ff469832ea2af5)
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
