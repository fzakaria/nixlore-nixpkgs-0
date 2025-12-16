From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] pam_pgsql: unstable-2020-05-05 -> 0-unstable-2025-01-24
Date: Tue, 16 Dec 2025 23:54:12 +0000
Message-ID: <471493.patch.c5c4e5390a76@nixpkgs.nixlore.dev>
In-Reply-To: <471493@nixpkgs.nixlore.dev>
References: <471493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471493/commits/c5c4e5390a760dcdd348a328810e85d7e1c54435
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9fa8e1dd435102cf9c5cf67bcbb17baf33184fa8)
---
 pkgs/by-name/pa/pam_pgsql/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/pam_pgsql/package.nix b/pkgs/by-name/pa/pam_pgsql/package.nix
index 56d1a2a8d432..363006803243 100644
--- a/pkgs/by-name/pa/pam_pgsql/package.nix
+++ b/pkgs/by-name/pa/pam_pgsql/package.nix
@@ -8,17 +8,18 @@
   libgcrypt,
   pam,
   libxcrypt,
+  unstableGitUpdater,
 }:
 
 stdenv.mkDerivation {
   pname = "pam_pgsql";
-  version = "unstable-2020-05-05";
+  version = "0-unstable-2025-01-24";
 
   src = fetchFromGitHub {
     owner = "pam-pgsql";
     repo = "pam-pgsql";
-    rev = "f9fd1e1a0daf754e6764a31db5cbec6f9fc02b3d";
-    sha256 = "1bvddrwyk1479wibyayzc24h62qzfnlbk9qvdhb31yw9yn17gp6k";
+    rev = "7834ce21c4f633e3eadc9abe86fa02991efc43ed";
+    hash = "sha256-hBkDEYZ8RBHav3tqDOD2uQ9m3U95wi4U9ebyQPqd5bo=";
   };
 
   nativeBuildInputs = [
@@ -34,6 +35,8 @@ stdenv.mkDerivation {
     libxcrypt
   ];
 
+  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
+
   meta = {
     description = "Support to authenticate against PostgreSQL for PAM-enabled applications";
     homepage = "https://github.com/pam-pgsql/pam-pgsql";
