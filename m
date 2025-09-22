From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] idris2: Put prelude in seperate derivation
Date: Mon, 22 Sep 2025 02:21:05 +0000
Message-ID: <445120.patch.429035971208@nixpkgs.nixlore.dev>
In-Reply-To: <445120@nixpkgs.nixlore.dev>
References: <445120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445120/commits/429035971208da8e9bd04234312e1aa087694833
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/id/idris2/base.nix               |  5 +++++
 pkgs/by-name/id/idris2/contrib.nix            | 12 ++++++++++
 pkgs/by-name/id/idris2/linear.nix             | 12 ++++++++++
 pkgs/by-name/id/idris2/network.nix            | 14 ++++++++++++
 pkgs/by-name/id/idris2/package.nix            |  6 +++++
 pkgs/by-name/id/idris2/prelude.nix            |  6 +++++
 pkgs/by-name/id/idris2/test.nix               | 14 ++++++++++++
 pkgs/by-name/id/idris2/unwrapped.nix          | 19 +++++++++++++++-
 pkgs/by-name/id/idris2/wrapped.nix            | 22 +++++++++++++++++--
 .../compilers/idris2/build-idris.nix          |  4 ++--
 .../compilers/idris2/idris2-lsp.nix           | 17 +++++++-------
 11 files changed, 118 insertions(+), 13 deletions(-)
 create mode 100644 pkgs/by-name/id/idris2/base.nix
 create mode 100644 pkgs/by-name/id/idris2/contrib.nix
 create mode 100644 pkgs/by-name/id/idris2/linear.nix
 create mode 100644 pkgs/by-name/id/idris2/network.nix
 create mode 100644 pkgs/by-name/id/idris2/prelude.nix
 create mode 100644 pkgs/by-name/id/idris2/test.nix

diff --git a/pkgs/by-name/id/idris2/base.nix b/pkgs/by-name/id/idris2/base.nix
new file mode 100644
index 000000000000..2d0b1aa5ebe9
--- /dev/null
+++ b/pkgs/by-name/id/idris2/base.nix
@@ -0,0 +1,5 @@
+{ mkPrelude, prelude }:
+mkPrelude {
+  name = "base";
+  dependencies = [ prelude ];
+}
diff --git a/pkgs/by-name/id/idris2/contrib.nix b/pkgs/by-name/id/idris2/contrib.nix
new file mode 100644
index 000000000000..4d15fe54961e
--- /dev/null
+++ b/pkgs/by-name/id/idris2/contrib.nix
@@ -0,0 +1,12 @@
+{
+  mkPrelude,
+  prelude,
+  base,
+}:
+mkPrelude {
+  name = "contrib";
+  dependencies = [
+    prelude
+    base
+  ];
+}
diff --git a/pkgs/by-name/id/idris2/linear.nix b/pkgs/by-name/id/idris2/linear.nix
new file mode 100644
index 000000000000..162618d272ac
--- /dev/null
+++ b/pkgs/by-name/id/idris2/linear.nix
@@ -0,0 +1,12 @@
+{
+  mkPrelude,
+  prelude,
+  base,
+}:
+mkPrelude {
+  name = "linear";
+  dependencies = [
+    prelude
+    base
+  ];
+}
diff --git a/pkgs/by-name/id/idris2/network.nix b/pkgs/by-name/id/idris2/network.nix
new file mode 100644
index 000000000000..c5c6deee1813
--- /dev/null
+++ b/pkgs/by-name/id/idris2/network.nix
@@ -0,0 +1,14 @@
+{
+  mkPrelude,
+  prelude,
+  base,
+  linear,
+}:
+mkPrelude {
+  name = "network";
+  dependencies = [
+    prelude
+    base
+    linear
+  ];
+}
diff --git a/pkgs/by-name/id/idris2/package.nix b/pkgs/by-name/id/idris2/package.nix
index 77adf53b0c34..1b296d002c1f 100644
--- a/pkgs/by-name/id/idris2/package.nix
+++ b/pkgs/by-name/id/idris2/package.nix
@@ -20,6 +20,12 @@ let
       };
       # Prelude libraries
       mkPrelude = callPackage ./mkPrelude.nix { }; # Build helper
+      prelude = callPackage ./prelude.nix { };
+      base = callPackage ./base.nix { };
+      linear = callPackage ./linear.nix { };
+      network = callPackage ./network.nix { };
+      contrib = callPackage ./contrib.nix { };
+      test = callPackage ./test.nix { };
 
       libidris2_support = callPackage ./libidris2_support.nix { };
       idris2-unwrapped = callPackage ./unwrapped.nix { };
diff --git a/pkgs/by-name/id/idris2/prelude.nix b/pkgs/by-name/id/idris2/prelude.nix
new file mode 100644
index 000000000000..7dd74db76f0d
--- /dev/null
+++ b/pkgs/by-name/id/idris2/prelude.nix
@@ -0,0 +1,6 @@
+{
+  mkPrelude,
+}:
+mkPrelude {
+  name = "prelude";
+}
diff --git a/pkgs/by-name/id/idris2/test.nix b/pkgs/by-name/id/idris2/test.nix
new file mode 100644
index 000000000000..6cbe06e0e487
--- /dev/null
+++ b/pkgs/by-name/id/idris2/test.nix
@@ -0,0 +1,14 @@
+{
+  mkPrelude,
+  prelude,
+  base,
+  contrib,
+}:
+mkPrelude {
+  name = "test";
+  dependencies = [
+    prelude
+    base
+    contrib
+  ];
+}
diff --git a/pkgs/by-name/id/idris2/unwrapped.nix b/pkgs/by-name/id/idris2/unwrapped.nix
index 42ac86fb5def..1aa7c86e9077 100644
--- a/pkgs/by-name/id/idris2/unwrapped.nix
+++ b/pkgs/by-name/id/idris2/unwrapped.nix
@@ -121,9 +121,26 @@ stdenv.mkDerivation (finalAttrs: {
       wrapped = testers.testVersion {
         package = finalAttrs.finalPackage.withPackages (p: [ p.idris2Api ]);
       };
+
+      prelude = testers.runCommand {
+        name = "idris2-prelude-wrapped";
+        script = ''
+          local packages=$(idris2 --list-packages)
+
+          if ! [[ $packages =~ "contrib" ]]; then
+            exit 1
+          fi
+
+          touch "$out"
+        '';
+
+        nativeBuildInputs = [
+          (finalAttrs.finalPackage.withPackages (_: [ ]))
+        ];
+      };
     }
     // (callPackage ./tests.nix {
-      idris2 = finalAttrs.finalPackage;
+      idris2 = finalAttrs.finalPackage.withPackages (_: [ ]);
       idris2Packages = idris2Packages.override { idris2 = finalAttrs.finalPackage; };
     });
 
diff --git a/pkgs/by-name/id/idris2/wrapped.nix b/pkgs/by-name/id/idris2/wrapped.nix
index 237f6761fc2a..c1170dc2d854 100644
--- a/pkgs/by-name/id/idris2/wrapped.nix
+++ b/pkgs/by-name/id/idris2/wrapped.nix
@@ -3,17 +3,34 @@
   makeBinaryWrapper,
   symlinkJoin,
   idris2-unwrapped,
+  prelude,
+  linear,
+  base,
+  network,
+  contrib,
+  test,
   extraPackages ? [ ],
 }:
 let
+  preludeLibs = [
+    prelude
+    linear
+    base
+    network
+    contrib
+    test
+  ];
   supportLibrariesPath = lib.makeLibraryPath [ idris2-unwrapped.libidris2_support ];
   supportSharePath = lib.makeSearchPath "share" [ idris2-unwrapped.libidris2_support ];
+  packagePath = lib.makeSearchPath "idris2-${idris2-unwrapped.version}" (
+    preludeLibs ++ extraPackages
+  );
 in
 symlinkJoin {
   inherit (idris2-unwrapped) version;
   pname = "idris2-wrapped";
 
-  paths = [ idris2-unwrapped ] ++ extraPackages;
+  paths = [ idris2-unwrapped ];
 
   nativeBuildInputs = [ makeBinaryWrapper ];
 
@@ -22,12 +39,13 @@ symlinkJoin {
       --set CHEZ "${lib.getExe idris2-unwrapped.chez}" \
       --suffix IDRIS2_LIBS ':' "${supportLibrariesPath}" \
       --suffix IDRIS2_DATA ':' "${supportSharePath}" \
-      --suffix IDRIS2_PACKAGE_PATH ':' "$out/idris2-${idris2-unwrapped.version}" \
+      --suffix IDRIS2_PACKAGE_PATH ':' ${packagePath} \
       --suffix LD_LIBRARY_PATH ':' "${supportLibrariesPath}" \
       --suffix DYLD_LIBRARY_PATH ':' "${supportLibrariesPath}"
   '';
 
   passthru = {
+    prelude = preludeLibs;
     unwrapped = idris2-unwrapped;
     src = idris2-unwrapped.src;
   }
diff --git a/pkgs/development/compilers/idris2/build-idris.nix b/pkgs/development/compilers/idris2/build-idris.nix
index 9a5a1f2818d7..93fb40f2af86 100644
--- a/pkgs/development/compilers/idris2/build-idris.nix
+++ b/pkgs/development/compilers/idris2/build-idris.nix
@@ -49,8 +49,8 @@ let
   idrName = "idris2-${idris2.version}";
   libSuffix = "lib/${idrName}";
   libDirs = libs: (lib.makeSearchPath libSuffix libs) + ":${idris2}/${idrName}";
-  supportDir = "${idris2}/${idrName}/lib";
-  drvAttrs = removeAttrs attrs [
+  supportDir = "${idris2.libidris2_support}/lib";
+  drvAttrs = builtins.removeAttrs attrs [
     "ipkgName"
     "idrisLibraries"
   ];
diff --git a/pkgs/development/compilers/idris2/idris2-lsp.nix b/pkgs/development/compilers/idris2/idris2-lsp.nix
index f5a3d93eab4a..68f7084df45e 100644
--- a/pkgs/development/compilers/idris2/idris2-lsp.nix
+++ b/pkgs/development/compilers/idris2/idris2-lsp.nix
@@ -6,17 +6,18 @@
 }:
 
 let
-  globalLibraries =
+  globalLibrariesPath =
     let
       idrName = "idris2-${idris2Packages.idris2.version}";
-      libSuffix = "lib/${idrName}";
     in
-    [
-      "\\$HOME/.nix-profile/lib/${idrName}"
-      "/run/current-system/sw/lib/${idrName}"
-      "${idris2Packages.idris2}/${idrName}"
-    ];
-  globalLibrariesPath = builtins.concatStringsSep ":" globalLibraries;
+    lib.makeSearchPath idrName (
+      [
+        "\\$HOME/.nix-profile/lib/"
+        "/run/current-system/sw/lib/"
+        "${idris2Packages.idris2}"
+      ]
+      ++ idris2Packages.idris2.prelude
+    );
 
   inherit (idris2Packages) idris2Api;
   lspLib = idris2Packages.buildIdris {
