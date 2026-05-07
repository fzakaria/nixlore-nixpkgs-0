From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pythia: migrate to by-name
Date: Thu, 07 May 2026 22:13:53 +0000
Message-ID: <517825.patch.5f2758caf5a9@nixpkgs.nixlore.dev>
In-Reply-To: <517825@nixpkgs.nixlore.dev>
References: <517825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517825/commits/5f2758caf5a9b1ac0f4317f73192632131a42fe5
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pythia/package.nix            | 63 +++++++++++++++++++
 .../libraries/physics/pythia/default.nix      | 59 -----------------
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 63 insertions(+), 63 deletions(-)
 create mode 100644 pkgs/by-name/py/pythia/package.nix
 delete mode 100644 pkgs/development/libraries/physics/pythia/default.nix

diff --git a/pkgs/by-name/py/pythia/package.nix b/pkgs/by-name/py/pythia/package.nix
new file mode 100644
index 000000000000..ac045173449f
--- /dev/null
+++ b/pkgs/by-name/py/pythia/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  boost,
+  fastjet,
+  fixDarwinDylibNames,
+  hepmc2,
+  lhapdf,
+  rsync,
+  zlib,
+}:
+
+let
+  hepmc = hepmc2;
+in
+
+stdenv.mkDerivation rec {
+  pname = "pythia";
+  version = "8.317";
+
+  src = fetchurl {
+    url = "https://pythia.org/download/pythia83/pythia${
+      builtins.replaceStrings [ "." ] [ "" ] version
+    }.tgz";
+    sha256 = "sha256-GuVR0U2sSV3f5rNEeSA16+QQ/mxgBNRKM14Ozg50Wt8=";
+  };
+
+  nativeBuildInputs = [ rsync ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ fixDarwinDylibNames ];
+  buildInputs = [
+    boost
+    fastjet
+    hepmc
+    zlib
+    lhapdf
+  ];
+
+  configureFlags = [
+    "--enable-shared"
+    "--with-lhapdf6=${lhapdf}"
+  ]
+  ++ (
+    if lib.versions.major hepmc.version == "3" then
+      [
+        "--with-hepmc3=${hepmc}"
+      ]
+    else
+      [
+        "--with-hepmc2=${hepmc}"
+      ]
+  );
+
+  enableParallelBuilding = true;
+
+  meta = {
+    description = "Program for the generation of high-energy physics events";
+    mainProgram = "pythia8-config";
+    license = lib.licenses.gpl2Only;
+    homepage = "https://pythia.org";
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ veprbl ];
+  };
+}
diff --git a/pkgs/development/libraries/physics/pythia/default.nix b/pkgs/development/libraries/physics/pythia/default.nix
deleted file mode 100644
index 88460017f792..000000000000
--- a/pkgs/development/libraries/physics/pythia/default.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  boost,
-  fastjet,
-  fixDarwinDylibNames,
-  hepmc,
-  lhapdf,
-  rsync,
-  zlib,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "pythia";
-  version = "8.317";
-
-  src = fetchurl {
-    url = "https://pythia.org/download/pythia83/pythia${
-      builtins.replaceStrings [ "." ] [ "" ] version
-    }.tgz";
-    sha256 = "sha256-GuVR0U2sSV3f5rNEeSA16+QQ/mxgBNRKM14Ozg50Wt8=";
-  };
-
-  nativeBuildInputs = [ rsync ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ fixDarwinDylibNames ];
-  buildInputs = [
-    boost
-    fastjet
-    hepmc
-    zlib
-    lhapdf
-  ];
-
-  configureFlags = [
-    "--enable-shared"
-    "--with-lhapdf6=${lhapdf}"
-  ]
-  ++ (
-    if lib.versions.major hepmc.version == "3" then
-      [
-        "--with-hepmc3=${hepmc}"
-      ]
-    else
-      [
-        "--with-hepmc2=${hepmc}"
-      ]
-  );
-
-  enableParallelBuilding = true;
-
-  meta = {
-    description = "Program for the generation of high-energy physics events";
-    mainProgram = "pythia8-config";
-    license = lib.licenses.gpl2Only;
-    homepage = "https://pythia.org";
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ veprbl ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d9399dc345bf..f4a4d6f11230 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11642,10 +11642,6 @@ with pkgs;
     python = null;
   };
 
-  pythia = callPackage ../development/libraries/physics/pythia {
-    hepmc = hepmc2;
-  };
-
   yoda-with-root = lowPrio (
     yoda.override {
       withRootSupport = true;
