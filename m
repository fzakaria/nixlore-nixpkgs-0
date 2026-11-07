From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgbadger: migrate to by-name
Date: Sat, 07 Nov 2026 16:13:52 +0000
Message-ID: <584552.patch.b214f28f9929@nixpkgs.nixlore.dev>
In-Reply-To: <584552@nixpkgs.nixlore.dev>
References: <584552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584552/commits/b214f28f992996a0e7beb84ff3485fff47d76eae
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
index 5c59149a1e88..1625f1475992 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2439,8 +2439,6 @@ with pkgs;
 
   nvfetcher = haskell.lib.compose.justStaticExecutables haskellPackages.nvfetcher;
 
-  pgbadger = perlPackages.callPackage ../tools/misc/pgbadger { };
-
   # ntfsprogs are merged into ntfs-3g
   ntfsprogs = pkgs.ntfs3g;
 
