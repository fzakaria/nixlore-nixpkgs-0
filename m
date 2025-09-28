From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] parallel-full: move to `pkgs/by-name`
Date: Sun, 28 Sep 2025 09:53:53 +0000
Message-ID: <446868.patch.760ed7b659e7@nixpkgs.nixlore.dev>
In-Reply-To: <446868@nixpkgs.nixlore.dev>
References: <446868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446868/commits/760ed7b659e76f4e931992ca7c2a66031a63f696
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/parallel-full/package.nix | 37 +++++++++++++++++++++++
 pkgs/tools/misc/parallel/wrapper.nix      | 37 -----------------------
 pkgs/top-level/all-packages.nix           |  2 --
 3 files changed, 37 insertions(+), 39 deletions(-)
 create mode 100644 pkgs/by-name/pa/parallel-full/package.nix
 delete mode 100644 pkgs/tools/misc/parallel/wrapper.nix

diff --git a/pkgs/by-name/pa/parallel-full/package.nix b/pkgs/by-name/pa/parallel-full/package.nix
new file mode 100644
index 000000000000..4b281fda0194
--- /dev/null
+++ b/pkgs/by-name/pa/parallel-full/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  symlinkJoin,
+  makeWrapper,
+  parallel,
+  perlPackages,
+  extraPerlPackages ? with perlPackages; [
+    DBI
+    DBDPg
+    DBDSQLite
+    DBDCSV
+    TextCSV
+  ],
+  willCite ? false,
+}:
+
+symlinkJoin {
+  name = "parallel-full-${parallel.version}";
+  inherit (parallel)
+    pname
+    version
+    meta
+    outputs
+    ;
+  nativeBuildInputs = [ makeWrapper ];
+  paths = [ parallel ];
+  postBuild = ''
+    ${lib.concatMapStringsSep "\n" (
+      output: "ln -s --no-target-directory ${parallel.${output}} \$${output}"
+    ) (lib.remove "out" parallel.outputs)}
+
+    rm $out/bin/parallel
+    makeWrapper ${parallel}/bin/parallel $out/bin/parallel \
+      --set PERL5LIB "${perlPackages.makeFullPerlPath extraPerlPackages}" \
+      ${lib.optionalString willCite "--add-flags --will-cite"}
+  '';
+}
diff --git a/pkgs/tools/misc/parallel/wrapper.nix b/pkgs/tools/misc/parallel/wrapper.nix
deleted file mode 100644
index 4b281fda0194..000000000000
--- a/pkgs/tools/misc/parallel/wrapper.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  symlinkJoin,
-  makeWrapper,
-  parallel,
-  perlPackages,
-  extraPerlPackages ? with perlPackages; [
-    DBI
-    DBDPg
-    DBDSQLite
-    DBDCSV
-    TextCSV
-  ],
-  willCite ? false,
-}:
-
-symlinkJoin {
-  name = "parallel-full-${parallel.version}";
-  inherit (parallel)
-    pname
-    version
-    meta
-    outputs
-    ;
-  nativeBuildInputs = [ makeWrapper ];
-  paths = [ parallel ];
-  postBuild = ''
-    ${lib.concatMapStringsSep "\n" (
-      output: "ln -s --no-target-directory ${parallel.${output}} \$${output}"
-    ) (lib.remove "out" parallel.outputs)}
-
-    rm $out/bin/parallel
-    makeWrapper ${parallel}/bin/parallel $out/bin/parallel \
-      --set PERL5LIB "${perlPackages.makeFullPerlPath extraPerlPackages}" \
-      ${lib.optionalString willCite "--add-flags --will-cite"}
-  '';
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f8aef52ecfb7..430cae43ec90 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3811,8 +3811,6 @@ with pkgs;
 
   paperwork = callPackage ../applications/office/paperwork/paperwork-gtk.nix { };
 
-  parallel-full = callPackage ../tools/misc/parallel/wrapper.nix { };
-
   parcellite = callPackage ../tools/misc/parcellite { };
 
   patchutils = callPackage ../tools/text/patchutils { };
