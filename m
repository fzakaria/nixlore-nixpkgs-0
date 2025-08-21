From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/40] eprover: move to by-name
Date: Thu, 21 Aug 2025 16:51:43 +0000
Message-ID: <435614.patch.713e620c1170@nixpkgs.nixlore.dev>
In-Reply-To: <435614@nixpkgs.nixlore.dev>
References: <435614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435614/commits/713e620c1170677951c45635e480333fbc9d0342
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/logic/eprover/default.nix         | 41 -------------------
 pkgs/by-name/ep/eprover/package.nix           | 41 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +-
 3 files changed, 42 insertions(+), 44 deletions(-)
 delete mode 100644 pkgs/applications/science/logic/eprover/default.nix
 create mode 100644 pkgs/by-name/ep/eprover/package.nix

diff --git a/pkgs/applications/science/logic/eprover/default.nix b/pkgs/applications/science/logic/eprover/default.nix
deleted file mode 100644
index e9153ef2ddae..000000000000
--- a/pkgs/applications/science/logic/eprover/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  which,
-  enableHO ? false,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "eprover";
-  version = "3.2";
-
-  src = fetchurl {
-    url = "https://wwwlehre.dhbw-stuttgart.de/~sschulz/WORK/E_DOWNLOAD/V_${finalAttrs.version}/E.tgz";
-    hash = "sha256-B0yOX8MGJHY0HOeQ/RWtgATTIta2YnhEvSdoqIML1K4=";
-  };
-
-  buildInputs = [ which ];
-
-  preConfigure = ''
-    sed -e 's/ *CC *= *gcc$//' -i Makefile.vars
-  '';
-
-  configureFlags = [
-    "--exec-prefix=$(out)"
-    "--man-prefix=$(out)/share/man"
-  ]
-  ++ lib.optionals enableHO [
-    "--enable-ho"
-  ];
-
-  meta = {
-    description = "Automated theorem prover for full first-order logic with equality";
-    homepage = "http://www.eprover.org/";
-    license = lib.licenses.gpl2;
-    maintainers = with lib.maintainers; [
-      raskin
-    ];
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/by-name/ep/eprover/package.nix b/pkgs/by-name/ep/eprover/package.nix
new file mode 100644
index 000000000000..e9153ef2ddae
--- /dev/null
+++ b/pkgs/by-name/ep/eprover/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  which,
+  enableHO ? false,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "eprover";
+  version = "3.2";
+
+  src = fetchurl {
+    url = "https://wwwlehre.dhbw-stuttgart.de/~sschulz/WORK/E_DOWNLOAD/V_${finalAttrs.version}/E.tgz";
+    hash = "sha256-B0yOX8MGJHY0HOeQ/RWtgATTIta2YnhEvSdoqIML1K4=";
+  };
+
+  buildInputs = [ which ];
+
+  preConfigure = ''
+    sed -e 's/ *CC *= *gcc$//' -i Makefile.vars
+  '';
+
+  configureFlags = [
+    "--exec-prefix=$(out)"
+    "--man-prefix=$(out)/share/man"
+  ]
+  ++ lib.optionals enableHO [
+    "--enable-ho"
+  ];
+
+  meta = {
+    description = "Automated theorem prover for full first-order logic with equality";
+    homepage = "http://www.eprover.org/";
+    license = lib.licenses.gpl2;
+    maintainers = with lib.maintainers; [
+      raskin
+    ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 520e813e9b0b..4c0978e95229 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15045,9 +15045,7 @@ with pkgs;
     ocaml = ocaml-ng.ocamlPackages_4_14_unsafe_string.ocaml;
   };
 
-  eprover = callPackage ../applications/science/logic/eprover { };
-
-  eprover-ho = callPackage ../applications/science/logic/eprover { enableHO = true; };
+  eprover-ho = eprover.override { enableHO = true; };
 
   giac-with-xcas = giac.override { enableGUI = true; };
 
