From: "git@71rd.net" <git@71rd.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] alerta-server: drop
Date: Wed, 07 Oct 2026 14:20:07 +0000
Message-ID: <571339.patch.ce6251b80329@nixpkgs.nixlore.dev>
In-Reply-To: <571339@nixpkgs.nixlore.dev>
References: <571339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571339/commits/ce6251b80329c920f0d0d5fcfcaf20f430b34d69
X-GitHub-Login: 71rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md      |  2 +
 pkgs/by-name/al/alerta-server/package.nix | 57 -----------------------
 pkgs/top-level/aliases.nix                |  1 +
 3 files changed, 3 insertions(+), 57 deletions(-)
 delete mode 100644 pkgs/by-name/al/alerta-server/package.nix

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 36f2eda94a47..ce14d2de2a14 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -267,6 +267,8 @@
 
 - `super-productivity` has been updated. The binary has been renamed from `super-productivity` to `superproductivity`. A symlink from the old name is provided for backward compatibility.
 
+- `alerta-server` has been removed, due to being unmaintained and marked as broken due to security vulnerabilities.
+
 - `buildFHSEnv`, `appimageTools.wrapAppImage`, and `appimageTools.wrapType2` now support the `finalAttrs` pattern. When using `wrapAppImage`, it is now recommended to pass the extracted AppImage to the `contents` attribute (instead of `src`), to avoid shadowing `src`. Passing the extracted contents to `src` is now deprecated and will be removed in a future release.
 
 - All databases of the MySQL family – `mysql`, `mariadb` and `percona` – now provide a client-only package `client` sub-attribute. Use the `<dbname>.client` package if the server components are not needed. The main package continues to ship the client binaries as well.
diff --git a/pkgs/by-name/al/alerta-server/package.nix b/pkgs/by-name/al/alerta-server/package.nix
deleted file mode 100644
index b774ec203cbf..000000000000
--- a/pkgs/by-name/al/alerta-server/package.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  lib,
-  python3,
-  fetchPypi,
-}:
-
-python3.pkgs.buildPythonApplication (finalAttrs: {
-  pname = "alerta-server";
-  version = "9.0.1";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-v4+0l5Sx9RTxmNFnKCoKrWFl1xu1JIRZ/kiI6zi/y0I=";
-  };
-
-  build-system = [ python3.pkgs.setuptools_80 ];
-
-  dependencies = with python3.pkgs; [
-    bcrypt
-    blinker
-    cryptography
-    flask
-    flask-compress
-    flask-cors
-    mohawk
-    psycopg2
-    pyjwt
-    pymongo
-    pyparsing
-    python-dateutil
-    pytz
-    pyyaml
-    requests
-    requests-hawk
-    sentry-sdk
-    setuptools
-  ];
-
-  # We can't run the tests from Nix, because they rely on the presence of a working MongoDB server
-  doCheck = false;
-
-  pythonImportsCheck = [
-    "alerta"
-  ];
-
-  meta = {
-    homepage = "https://alerta.io";
-    description = "Alerta Monitoring System server";
-    mainProgram = "alertad";
-    license = lib.licenses.asl20;
-    maintainers = [ ];
-    knownVulnerabilities = [
-      "CVE-2026-34400: vulnerable to SQL injection via the Postgres query parser, which built WHERE clauses by interpolating user-supplied search terms directly into SQL strings via f-strings. This issue has been patched in version 9.1.0." # 505619 in nixpkgs
-    ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 4d652df3ba29..2ada2b1c684c 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -288,6 +288,7 @@ mapAliases {
   akkoma-frontends.admin-fe = throw "'akkoma-frontends.admin-fe' has been renamed to/replaced by 'akkoma-admin-fe'"; # Converted to throw 2025-10-27
   akkoma-frontends.akkoma-fe = throw "'akkoma-frontends.akkoma-fe' has been renamed to/replaced by 'akkoma-fe'"; # Converted to throw 2025-10-27
   alac = throw "'alac' has been removed, as it was unmaintained and contains several vulnerabilities"; # Added 2026-09-26
+  alerta-server = throw "'alerta-server' has been removed, due to being unmaintained and being marked as broken due to unfixed CVEs in the packaged version"; # Added 2026-10-01
   alexandria = throw "'alexandria' has been removed as it was unmaintained upstream and depended on webkitgtk 4.0 and libsoup 2.4 via Tauri v1"; # Added 2026-06-07
   amazon-ecs-cli = throw "'amazon-ecs-cli' has been removed due to being unmaintained upstream"; # Added 2026-01-19
   amazon-qldb-shell = throw "'amazon-qldb-shell' has been removed due to being unmaintained upstream"; # Added 2025-07-30
