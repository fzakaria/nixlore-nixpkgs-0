From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/40] spass: move to by-name
Date: Thu, 21 Aug 2025 16:51:40 +0000
Message-ID: <435614.patch.51c20b27d85e@nixpkgs.nixlore.dev>
In-Reply-To: <435614@nixpkgs.nixlore.dev>
References: <435614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435614/commits/51c20b27d85ed7967ae13a48b5012406d0891b7c
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/logic/spass/default.nix           | 51 -------------------
 pkgs/by-name/sp/spass/package.nix             | 51 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 51 insertions(+), 55 deletions(-)
 delete mode 100644 pkgs/applications/science/logic/spass/default.nix
 create mode 100644 pkgs/by-name/sp/spass/package.nix

diff --git a/pkgs/applications/science/logic/spass/default.nix b/pkgs/applications/science/logic/spass/default.nix
deleted file mode 100644
index fff6a6b0858b..000000000000
--- a/pkgs/applications/science/logic/spass/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  bison,
-  flex,
-}:
-
-let
-  baseVersion = "3";
-  minorVersion = "9";
-
-  extraTools =
-    "FLOTTER prolog2dfg dfg2otter dfg2dimacs dfg2tptp"
-    + " dfg2ascii dfg2dfg tptp2dfg dimacs2dfg pgen rescmp";
-in
-
-stdenv.mkDerivation {
-  pname = "spass";
-  version = "${baseVersion}.${minorVersion}";
-
-  src = fetchurl {
-    url = "http://www.spass-prover.org/download/sources/spass${baseVersion}${minorVersion}.tgz";
-    sha256 = "11cyn3kcff4r79rsw2s0xm6rdb8bi0kpkazv2b48jhcms7xw75qp";
-  };
-
-  sourceRoot = ".";
-
-  nativeBuildInputs = [
-    bison
-    flex
-  ];
-
-  buildPhase = ''
-    make RM="rm -f" proparser.c ${extraTools} opt
-  '';
-  installPhase = ''
-    mkdir -p $out/bin
-    install -m0755 SPASS ${extraTools} $out/bin/
-  '';
-
-  meta = with lib; {
-    description = "Automated theorem prover for first-order logic";
-    maintainers = with maintainers; [
-      raskin
-    ];
-    platforms = platforms.unix;
-    license = licenses.bsd2;
-    downloadPage = "http://www.spass-prover.org/download/index.html";
-  };
-}
diff --git a/pkgs/by-name/sp/spass/package.nix b/pkgs/by-name/sp/spass/package.nix
new file mode 100644
index 000000000000..2d98238a14ae
--- /dev/null
+++ b/pkgs/by-name/sp/spass/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  gccStdenv,
+  fetchurl,
+  bison,
+  flex,
+}:
+
+let
+  baseVersion = "3";
+  minorVersion = "9";
+
+  extraTools =
+    "FLOTTER prolog2dfg dfg2otter dfg2dimacs dfg2tptp"
+    + " dfg2ascii dfg2dfg tptp2dfg dimacs2dfg pgen rescmp";
+in
+
+gccStdenv.mkDerivation {
+  pname = "spass";
+  version = "${baseVersion}.${minorVersion}";
+
+  src = fetchurl {
+    url = "http://www.spass-prover.org/download/sources/spass${baseVersion}${minorVersion}.tgz";
+    sha256 = "11cyn3kcff4r79rsw2s0xm6rdb8bi0kpkazv2b48jhcms7xw75qp";
+  };
+
+  sourceRoot = ".";
+
+  nativeBuildInputs = [
+    bison
+    flex
+  ];
+
+  buildPhase = ''
+    make RM="rm -f" proparser.c ${extraTools} opt
+  '';
+  installPhase = ''
+    mkdir -p $out/bin
+    install -m0755 SPASS ${extraTools} $out/bin/
+  '';
+
+  meta = with lib; {
+    description = "Automated theorem prover for first-order logic";
+    maintainers = with maintainers; [
+      raskin
+    ];
+    platforms = platforms.unix;
+    license = licenses.bsd2;
+    downloadPage = "http://www.spass-prover.org/download/index.html";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aca6eea8ff3f..c89af425f8dc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15091,10 +15091,6 @@ with pkgs;
     inherit (ocaml-ng.ocamlPackages_4_14) ocaml;
   };
 
-  spass = callPackage ../applications/science/logic/spass {
-    stdenv = gccStdenv;
-  };
-
   statverif = callPackage ../applications/science/logic/statverif {
     ocaml = ocaml-ng.ocamlPackages_4_14_unsafe_string.ocaml;
   };
