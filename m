From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] parallel: move to `pkgs/by-name`
Date: Sun, 28 Sep 2025 09:53:50 +0000
Message-ID: <446868.patch.fea270510ec8@nixpkgs.nixlore.dev>
In-Reply-To: <446868@nixpkgs.nixlore.dev>
References: <446868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446868/commits/fea270510ec85a484cb7df119996d6adc57a8fdd
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/parallel/package.nix | 89 ++++++++++++++++++++++++++++
 pkgs/tools/misc/parallel/default.nix | 89 ----------------------------
 pkgs/top-level/all-packages.nix      |  2 -
 3 files changed, 89 insertions(+), 91 deletions(-)
 create mode 100644 pkgs/by-name/pa/parallel/package.nix
 delete mode 100644 pkgs/tools/misc/parallel/default.nix

diff --git a/pkgs/by-name/pa/parallel/package.nix b/pkgs/by-name/pa/parallel/package.nix
new file mode 100644
index 000000000000..cc9dacc51e94
--- /dev/null
+++ b/pkgs/by-name/pa/parallel/package.nix
@@ -0,0 +1,89 @@
+{
+  fetchurl,
+  lib,
+  stdenv,
+  perl,
+  makeWrapper,
+  procps,
+  coreutils,
+  gawk,
+  buildPackages,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "parallel";
+  version = "20250822";
+
+  src = fetchurl {
+    url = "mirror://gnu/parallel/parallel-${version}.tar.bz2";
+    hash = "sha256-AZ0yhyKGfP/pGMRJNkMIwN8EhFbGkpm5FFGj5vrJFno=";
+  };
+
+  outputs = [
+    "out"
+    "man"
+    "doc"
+  ];
+
+  strictDeps = true;
+  nativeBuildInputs = [
+    makeWrapper
+    perl
+  ];
+  buildInputs = [
+    perl
+    procps
+  ];
+
+  postPatch = lib.optionalString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    substituteInPlace Makefile.in \
+      --replace '$(DESTDIR)$(bindir)/parallel --shell-completion' '${lib.getExe buildPackages.parallel} --shell-completion'
+  '';
+
+  preInstall = ''
+    patchShebangs ./src/parallel
+  '';
+
+  postInstall = ''
+    wrapProgram $out/bin/parallel \
+      --prefix PATH : "${
+        lib.makeBinPath [
+          procps
+          perl
+          coreutils
+          gawk
+        ]
+      }"
+  '';
+
+  doCheck = true;
+
+  meta = with lib; {
+    description = "Shell tool for executing jobs in parallel";
+    longDescription = ''
+      GNU Parallel is a shell tool for executing jobs in parallel.  A job
+      is typically a single command or a small script that has to be run
+      for each of the lines in the input.  The typical input is a list of
+      files, a list of hosts, a list of users, or a list of tables.
+
+      If you use xargs today you will find GNU Parallel very easy to use.
+      If you write loops in shell, you will find GNU Parallel may be able
+      to replace most of the loops and make them run faster by running
+      jobs in parallel.  If you use ppss or pexec you will find GNU
+      Parallel will often make the command easier to read.
+
+      GNU Parallel makes sure output from the commands is the same output
+      as you would get had you run the commands sequentially.  This makes
+      it possible to use output from GNU Parallel as input for other
+      programs.
+    '';
+    homepage = "https://www.gnu.org/software/parallel/";
+    license = licenses.gpl3Plus;
+    platforms = platforms.all;
+    maintainers = with maintainers; [
+      pSub
+      tomberek
+    ];
+    mainProgram = "parallel";
+  };
+}
diff --git a/pkgs/tools/misc/parallel/default.nix b/pkgs/tools/misc/parallel/default.nix
deleted file mode 100644
index cc9dacc51e94..000000000000
--- a/pkgs/tools/misc/parallel/default.nix
+++ /dev/null
@@ -1,89 +0,0 @@
-{
-  fetchurl,
-  lib,
-  stdenv,
-  perl,
-  makeWrapper,
-  procps,
-  coreutils,
-  gawk,
-  buildPackages,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "parallel";
-  version = "20250822";
-
-  src = fetchurl {
-    url = "mirror://gnu/parallel/parallel-${version}.tar.bz2";
-    hash = "sha256-AZ0yhyKGfP/pGMRJNkMIwN8EhFbGkpm5FFGj5vrJFno=";
-  };
-
-  outputs = [
-    "out"
-    "man"
-    "doc"
-  ];
-
-  strictDeps = true;
-  nativeBuildInputs = [
-    makeWrapper
-    perl
-  ];
-  buildInputs = [
-    perl
-    procps
-  ];
-
-  postPatch = lib.optionalString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    substituteInPlace Makefile.in \
-      --replace '$(DESTDIR)$(bindir)/parallel --shell-completion' '${lib.getExe buildPackages.parallel} --shell-completion'
-  '';
-
-  preInstall = ''
-    patchShebangs ./src/parallel
-  '';
-
-  postInstall = ''
-    wrapProgram $out/bin/parallel \
-      --prefix PATH : "${
-        lib.makeBinPath [
-          procps
-          perl
-          coreutils
-          gawk
-        ]
-      }"
-  '';
-
-  doCheck = true;
-
-  meta = with lib; {
-    description = "Shell tool for executing jobs in parallel";
-    longDescription = ''
-      GNU Parallel is a shell tool for executing jobs in parallel.  A job
-      is typically a single command or a small script that has to be run
-      for each of the lines in the input.  The typical input is a list of
-      files, a list of hosts, a list of users, or a list of tables.
-
-      If you use xargs today you will find GNU Parallel very easy to use.
-      If you write loops in shell, you will find GNU Parallel may be able
-      to replace most of the loops and make them run faster by running
-      jobs in parallel.  If you use ppss or pexec you will find GNU
-      Parallel will often make the command easier to read.
-
-      GNU Parallel makes sure output from the commands is the same output
-      as you would get had you run the commands sequentially.  This makes
-      it possible to use output from GNU Parallel as input for other
-      programs.
-    '';
-    homepage = "https://www.gnu.org/software/parallel/";
-    license = licenses.gpl3Plus;
-    platforms = platforms.all;
-    maintainers = with maintainers; [
-      pSub
-      tomberek
-    ];
-    mainProgram = "parallel";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e7a82f49c6f7..f8aef52ecfb7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3811,8 +3811,6 @@ with pkgs;
 
   paperwork = callPackage ../applications/office/paperwork/paperwork-gtk.nix { };
 
-  parallel = callPackage ../tools/misc/parallel { };
-
   parallel-full = callPackage ../tools/misc/parallel/wrapper.nix { };
 
   parcellite = callPackage ../tools/misc/parcellite { };
