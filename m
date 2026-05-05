From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgbadger: 12.4 -> 13.2
Date: Tue, 05 May 2026 15:39:04 +0000
Message-ID: <516916.patch.588fdd2a9234@nixpkgs.nixlore.dev>
In-Reply-To: <516916@nixpkgs.nixlore.dev>
References: <516916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516916/commits/588fdd2a92348c7e47ddea984b4de72754255b8d
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pgbadger/package.nix | 54 ++++++++++++++++++++++++
 pkgs/tools/misc/pgbadger/default.nix | 61 ----------------------------
 pkgs/top-level/all-packages.nix      |  2 -
 3 files changed, 54 insertions(+), 63 deletions(-)
 create mode 100644 pkgs/by-name/pg/pgbadger/package.nix
 delete mode 100644 pkgs/tools/misc/pgbadger/default.nix

diff --git a/pkgs/by-name/pg/pgbadger/package.nix b/pkgs/by-name/pg/pgbadger/package.nix
new file mode 100644
index 000000000000..23f0070c0059
--- /dev/null
+++ b/pkgs/by-name/pg/pgbadger/package.nix
@@ -0,0 +1,54 @@
+{
+  bzip2,
+  fetchFromGitHub,
+  perlPackages,
+  lib,
+  nix-update-script,
+  versionCheckHook,
+  which,
+}:
+perlPackages.buildPerlPackage rec {
+  pname = "pgbadger";
+  version = "13.2";
+
+  src = fetchFromGitHub {
+    owner = "darold";
+    repo = "pgbadger";
+    tag = "v${version}";
+    hash = "sha256-i2EamGk+urwTQNaiphJw0QIjLq/OpRdQzsR6ytaZc7k=";
+  };
+
+  postPatch = ''
+    patchShebangs ./pgbadger
+  '';
+
+  outputs = [ "out" ];
+
+  env.PERL_MM_OPT = "INSTALL_BASE=${placeholder "out"}";
+
+  buildInputs = [
+    perlPackages.JSONXS
+    perlPackages.PodMarkdown
+    perlPackages.TextCSV_XS
+  ];
+
+  nativeCheckInputs = [
+    bzip2
+    which
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    homepage = "https://pgbadger.darold.net/";
+    description = "Fast PostgreSQL log analyzer";
+    changelog = "https://github.com/darold/pgbadger/releases/tag/v${version}";
+    license = lib.licenses.postgresql;
+    mainProgram = "pgbadger";
+    maintainers = with lib.maintainers; [ EpicEric ];
+  };
+}
diff --git a/pkgs/tools/misc/pgbadger/default.nix b/pkgs/tools/misc/pgbadger/default.nix
deleted file mode 100644
index a40067490fa8..000000000000
--- a/pkgs/tools/misc/pgbadger/default.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  buildPerlPackage,
-  bzip2,
-  fetchFromGitHub,
-  JSONXS,
-  lib,
-  nix-update-script,
-  pgbadger,
-  PodMarkdown,
-  testers,
-  TextCSV_XS,
-  which,
-}:
-
-buildPerlPackage rec {
-  pname = "pgbadger";
-  version = "12.4";
-
-  src = fetchFromGitHub {
-    owner = "darold";
-    repo = "pgbadger";
-    tag = "v${version}";
-    hash = "sha256-an/BOkQsMkTXS0HywV1JWerS16HRbO1MHVleYhVqmBM=";
-  };
-
-  postPatch = ''
-    patchShebangs ./pgbadger
-  '';
-
-  outputs = [ "out" ];
-
-  env.PERL_MM_OPT = "INSTALL_BASE=${placeholder "out"}";
-
-  buildInputs = [
-    JSONXS
-    PodMarkdown
-    TextCSV_XS
-  ];
-
-  nativeCheckInputs = [
-    bzip2
-    which
-  ];
-
-  passthru = {
-    tests.version = testers.testVersion {
-      inherit version;
-      command = "${lib.getExe pgbadger} --version";
-      package = pgbadger;
-    };
-    updateScript = nix-update-script { };
-  };
-
-  meta = {
-    homepage = "https://github.com/darold/pgbadger";
-    description = "Fast PostgreSQL Log Analyzer";
-    changelog = "https://github.com/darold/pgbadger/raw/v${version}/ChangeLog";
-    license = lib.licenses.postgresql;
-    mainProgram = "pgbadger";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 001ee576682d..17361abebe4c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2947,8 +2947,6 @@ with pkgs;
   pandoc-secnos = python3Packages.callPackage ../tools/misc/pandoc-secnos { };
   pandoc-tablenos = python3Packages.callPackage ../tools/misc/pandoc-tablenos { };
 
-  pgbadger = perlPackages.callPackage ../tools/misc/pgbadger { };
-
   nifskope = libsForQt5.callPackage ../tools/graphics/nifskope { };
 
   nsjail = callPackage ../tools/security/nsjail {
