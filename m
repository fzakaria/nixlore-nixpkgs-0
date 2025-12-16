From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] pam_pgsql: rename to pam-pgsql
Date: Tue, 16 Dec 2025 23:54:14 +0000
Message-ID: <471493.patch.e963dd70834d@nixpkgs.nixlore.dev>
In-Reply-To: <471493@nixpkgs.nixlore.dev>
References: <471493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471493/commits/e963dd70834d8d92112c6c133b5fb8221afc4bf6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0b5235f8412390823b17f13b11535416ad567b12)
---
 pkgs/by-name/pa/pam-pgsql/package.nix | 47 +++++++++++++++++++++++++++
 pkgs/by-name/pa/pam_pgsql/package.nix | 47 ---------------------------
 pkgs/top-level/aliases.nix            |  1 +
 3 files changed, 48 insertions(+), 47 deletions(-)
 create mode 100644 pkgs/by-name/pa/pam-pgsql/package.nix
 delete mode 100644 pkgs/by-name/pa/pam_pgsql/package.nix

diff --git a/pkgs/by-name/pa/pam-pgsql/package.nix b/pkgs/by-name/pa/pam-pgsql/package.nix
new file mode 100644
index 000000000000..f92f2ad09fbf
--- /dev/null
+++ b/pkgs/by-name/pa/pam-pgsql/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  pkg-config,
+  libpq,
+  libgcrypt,
+  pam,
+  libxcrypt,
+  unstableGitUpdater,
+}:
+
+stdenv.mkDerivation {
+  pname = "pam-pgsql";
+  version = "0-unstable-2025-01-24";
+
+  src = fetchFromGitHub {
+    owner = "pam-pgsql";
+    repo = "pam-pgsql";
+    rev = "7834ce21c4f633e3eadc9abe86fa02991efc43ed";
+    hash = "sha256-hBkDEYZ8RBHav3tqDOD2uQ9m3U95wi4U9ebyQPqd5bo=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    libpq.pg_config
+  ];
+
+  buildInputs = [
+    libgcrypt
+    pam
+    libpq
+    libxcrypt
+  ];
+
+  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
+
+  meta = {
+    description = "Support to authenticate against PostgreSQL for PAM-enabled applications";
+    homepage = "https://github.com/pam-pgsql/pam-pgsql";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ moraxyc ];
+  };
+}
diff --git a/pkgs/by-name/pa/pam_pgsql/package.nix b/pkgs/by-name/pa/pam_pgsql/package.nix
deleted file mode 100644
index f03fa69149ca..000000000000
--- a/pkgs/by-name/pa/pam_pgsql/package.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoreconfHook,
-  pkg-config,
-  libpq,
-  libgcrypt,
-  pam,
-  libxcrypt,
-  unstableGitUpdater,
-}:
-
-stdenv.mkDerivation {
-  pname = "pam_pgsql";
-  version = "0-unstable-2025-01-24";
-
-  src = fetchFromGitHub {
-    owner = "pam-pgsql";
-    repo = "pam-pgsql";
-    rev = "7834ce21c4f633e3eadc9abe86fa02991efc43ed";
-    hash = "sha256-hBkDEYZ8RBHav3tqDOD2uQ9m3U95wi4U9ebyQPqd5bo=";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-    libpq.pg_config
-  ];
-
-  buildInputs = [
-    libgcrypt
-    pam
-    libpq
-    libxcrypt
-  ];
-
-  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
-
-  meta = {
-    description = "Support to authenticate against PostgreSQL for PAM-enabled applications";
-    homepage = "https://github.com/pam-pgsql/pam-pgsql";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ moraxyc ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index b920753c98f8..2c2a00252600 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1219,6 +1219,7 @@ mapAliases {
   pacup = throw "'pacup' has been renamed to/replaced by 'perlPackages.pacup'"; # Converted to throw 2025-10-27
   PageEdit = throw "'PageEdit' has been renamed to/replaced by 'pageedit'"; # Converted to throw 2025-10-27
   pal = throw "pal has been removed, as it was broken"; # Added 2025-08-25
+  pam_pgsql = pam-pgsql; # Added 2025-12-16
   pangolin = throw "pangolin has been removed due to lack of maintenance"; # Added 2025-11-17
   paperless-ng = throw "'paperless-ng' has been renamed to/replaced by 'paperless-ngx'"; # Converted to throw 2025-10-27
   parcellite = throw "'parcellite' was remove due to lack of maintenance and relying on gtk2"; # Added 2025-10-03
