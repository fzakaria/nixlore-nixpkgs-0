From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/24] pgbadger: migrate to by-name
Date: Mon, 27 Apr 2026 13:46:20 +0000
Message-ID: <514031.patch.f95ba1852065@nixpkgs.nixlore.dev>
In-Reply-To: <514031@nixpkgs.nixlore.dev>
References: <514031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514031/commits/f95ba1852065330ceef60ae50f120493a59470b4
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pgbadger/package.nix | 58 ++++++++++++++++++++++++++
 pkgs/tools/misc/pgbadger/default.nix | 61 ----------------------------
 pkgs/top-level/all-packages.nix      |  2 -
 3 files changed, 58 insertions(+), 63 deletions(-)
 create mode 100644 pkgs/by-name/pg/pgbadger/package.nix
 delete mode 100644 pkgs/tools/misc/pgbadger/default.nix

diff --git a/pkgs/by-name/pg/pgbadger/package.nix b/pkgs/by-name/pg/pgbadger/package.nix
new file mode 100644
index 000000000000..256c7ba281ca
--- /dev/null
+++ b/pkgs/by-name/pg/pgbadger/package.nix
@@ -0,0 +1,58 @@
+{
+  perlPackages,
+  bzip2,
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  pgbadger,
+  testers,
+  which,
+}:
+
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
+  passthru = {
+    tests.version = testers.testVersion {
+      inherit version;
+      command = "${lib.getExe pgbadger} --version";
+      package = pgbadger;
+    };
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    homepage = "https://github.com/darold/pgbadger";
+    description = "Fast PostgreSQL Log Analyzer";
+    changelog = "https://github.com/darold/pgbadger/raw/v${version}/ChangeLog";
+    license = lib.licenses.postgresql;
+    mainProgram = "pgbadger";
+  };
+}
diff --git a/pkgs/tools/misc/pgbadger/default.nix b/pkgs/tools/misc/pgbadger/default.nix
deleted file mode 100644
index 17de3ebf1f7a..000000000000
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
-  version = "13.2";
-
-  src = fetchFromGitHub {
-    owner = "darold";
-    repo = "pgbadger";
-    tag = "v${version}";
-    hash = "sha256-i2EamGk+urwTQNaiphJw0QIjLq/OpRdQzsR6ytaZc7k=";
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
index cec2b7d13016..78de07daac24 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2816,8 +2816,6 @@ with pkgs;
   pandoc-secnos = python3Packages.callPackage ../tools/misc/pandoc-secnos { };
   pandoc-tablenos = python3Packages.callPackage ../tools/misc/pandoc-tablenos { };
 
-  pgbadger = perlPackages.callPackage ../tools/misc/pgbadger { };
-
   nsjail = callPackage ../tools/security/nsjail {
     protobuf = protobuf_21;
   };
