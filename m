From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] statverif: migrae to by-name
Date: Mon, 08 Jun 2026 00:19:36 +0000
Message-ID: <529333.patch.092b433c333b@nixpkgs.nixlore.dev>
In-Reply-To: <529333@nixpkgs.nixlore.dev>
References: <529333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529333/commits/092b433c333ba418d4bde633f4630bd2e1a02a05
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/logic/statverif/default.nix       | 41 -----------------
 pkgs/by-name/st/statverif/package.nix         | 44 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 44 insertions(+), 45 deletions(-)
 delete mode 100644 pkgs/applications/science/logic/statverif/default.nix
 create mode 100644 pkgs/by-name/st/statverif/package.nix

diff --git a/pkgs/applications/science/logic/statverif/default.nix b/pkgs/applications/science/logic/statverif/default.nix
deleted file mode 100644
index 6e6090ffaa14..000000000000
--- a/pkgs/applications/science/logic/statverif/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  ocaml,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "statverif";
-  version = "1.86pl4";
-
-  src = fetchurl {
-    url = "http://prosecco.gforge.inria.fr/personal/bblanche/proverif/proverif${version}.tar.gz";
-    sha256 = "163vdcixs764jj8xa08w80qm4kcijf7xj911yp8jvz6pi1q5g13i";
-  };
-
-  pf-patch = fetchurl {
-    url = "http://markryan.eu/research/statverif/files/proverif-${version}-statverif-2657ab4.patch";
-    sha256 = "113jjhi1qkcggbsmbw8fa9ln8vs7vy2r288szks7rn0jjn0wxmbw";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [ ocaml ];
-
-  patchPhase = "patch -p1 < ${pf-patch}";
-  buildPhase = "./build";
-  installPhase = ''
-    mkdir -p $out/bin
-    cp ./proverif      $out/bin/statverif
-    cp ./proveriftotex $out/bin/statveriftotex
-  '';
-
-  meta = {
-    description = "Verification of stateful processes (via Proverif)";
-    homepage = "https://markryan.eu/research/statverif/";
-    license = lib.licenses.gpl2;
-    platforms = lib.platforms.unix;
-    maintainers = [ lib.maintainers.thoughtpolice ];
-  };
-}
diff --git a/pkgs/by-name/st/statverif/package.nix b/pkgs/by-name/st/statverif/package.nix
new file mode 100644
index 000000000000..8aabfaba4798
--- /dev/null
+++ b/pkgs/by-name/st/statverif/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  ocaml-ng,
+}:
+
+let
+  ocaml = ocaml-ng.ocamlPackages_4_14_unsafe_string.ocaml;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "statverif";
+  version = "1.86pl4";
+
+  src = fetchurl {
+    url = "http://prosecco.gforge.inria.fr/personal/bblanche/proverif/proverif${finalAttrs.version}.tar.gz";
+    sha256 = "163vdcixs764jj8xa08w80qm4kcijf7xj911yp8jvz6pi1q5g13i";
+  };
+
+  pf-patch = fetchurl {
+    url = "http://markryan.eu/research/statverif/files/proverif-${finalAttrs.version}-statverif-2657ab4.patch";
+    sha256 = "113jjhi1qkcggbsmbw8fa9ln8vs7vy2r288szks7rn0jjn0wxmbw";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [ ocaml ];
+
+  patchPhase = "patch -p1 < ${finalAttrs.pf-patch}";
+  buildPhase = "./build";
+  installPhase = ''
+    mkdir -p $out/bin
+    cp ./proverif      $out/bin/statverif
+    cp ./proveriftotex $out/bin/statveriftotex
+  '';
+
+  meta = {
+    description = "Verification of stateful processes (via Proverif)";
+    homepage = "https://markryan.eu/research/statverif/";
+    license = lib.licenses.gpl2;
+    platforms = lib.platforms.unix;
+    maintainers = [ lib.maintainers.thoughtpolice ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ea82fe155297..72f3e478cbb3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10747,10 +10747,6 @@ with pkgs;
     inherit (ocaml-ng.ocamlPackages_4_14) ocaml;
   };
 
-  statverif = callPackage ../applications/science/logic/statverif {
-    ocaml = ocaml-ng.ocamlPackages_4_14_unsafe_string.ocaml;
-  };
-
   why3 = callPackage ../applications/science/logic/why3 { coqPackages = coqPackages_8_20; };
 
   tlaps = callPackage ../applications/science/logic/tlaplus/tlaps.nix {
