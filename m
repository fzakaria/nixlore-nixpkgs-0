From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/32] libbap: move to pkgs/by-name
Date: Sat, 17 Jan 2026 00:06:29 +0000
Message-ID: <480855.patch.76625e41fbec@nixpkgs.nixlore.dev>
In-Reply-To: <480855@nixpkgs.nixlore.dev>
References: <480855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480855/commits/76625e41fbec2b75e5a943ce9465d9e4ec21ae59
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/li/libbap/package.nix            | 49 ++++++++++++++++++
 pkgs/development/libraries/libbap/default.nix | 50 -------------------
 pkgs/top-level/all-packages.nix               | 10 ----
 3 files changed, 49 insertions(+), 60 deletions(-)
 create mode 100644 pkgs/by-name/li/libbap/package.nix
 delete mode 100644 pkgs/development/libraries/libbap/default.nix

diff --git a/pkgs/by-name/li/libbap/package.nix b/pkgs/by-name/li/libbap/package.nix
new file mode 100644
index 000000000000..8b143e3c430b
--- /dev/null
+++ b/pkgs/by-name/li/libbap/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  which,
+  ocaml-ng,
+}:
+
+stdenv.mkDerivation {
+  pname = "libbap";
+  version = "master-2022-07-13";
+
+  src = fetchFromGitHub {
+    owner = "BinaryAnalysisPlatform";
+    repo = "bap-bindings";
+    rev = "4d324dd794f8e022e8eddecbb2ae2e7b28173947";
+    hash = "sha256-la47HR+i99ueDEWR91YIXGdKflpE1E0qmmJjeowmGSI=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    which
+  ]
+  ++ (with ocaml-ng.ocamlPackages_4_14; [
+    ocaml
+    findlib
+  ]);
+
+  buildInputs = with ocaml-ng.ocamlPackages_4_14; [
+    bap
+    ctypes
+    ctypes-foreign
+  ];
+
+  preInstall = ''
+    mkdir -p $out/lib
+    mkdir -p $out/include
+  '';
+
+  meta = {
+    homepage = "https://github.com/binaryanalysisplatform/bap-bindings";
+    description = "C library for interacting with BAP";
+    maintainers = [ lib.maintainers.maurer ];
+    platforms = lib.platforms.unix;
+    license = lib.licenses.mit;
+    broken = true; # Not compatible with JaneStreet libraries 0.17
+  };
+}
diff --git a/pkgs/development/libraries/libbap/default.nix b/pkgs/development/libraries/libbap/default.nix
deleted file mode 100644
index 91957222f168..000000000000
--- a/pkgs/development/libraries/libbap/default.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  bap,
-  ocaml,
-  findlib,
-  ctypes,
-  ctypes-foreign,
-  autoreconfHook,
-  which,
-}:
-
-stdenv.mkDerivation {
-  pname = "libbap";
-  version = "master-2022-07-13";
-
-  src = fetchFromGitHub {
-    owner = "BinaryAnalysisPlatform";
-    repo = "bap-bindings";
-    rev = "4d324dd794f8e022e8eddecbb2ae2e7b28173947";
-    hash = "sha256-la47HR+i99ueDEWR91YIXGdKflpE1E0qmmJjeowmGSI=";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    which
-    ocaml
-    findlib
-  ];
-  buildInputs = [
-    bap
-    ctypes
-    ctypes-foreign
-  ];
-
-  preInstall = ''
-    mkdir -p $out/lib
-    mkdir -p $out/include
-  '';
-
-  meta = {
-    homepage = "https://github.com/binaryanalysisplatform/bap-bindings";
-    description = "C library for interacting with BAP";
-    maintainers = [ lib.maintainers.maurer ];
-    platforms = lib.platforms.unix;
-    license = lib.licenses.mit;
-    broken = true; # Not compatible with JaneStreet libraries 0.17
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7fa419238954..ae4b00cdb1d3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7130,16 +7130,6 @@ with pkgs;
   libappindicator-gtk3 = libappindicator.override { gtkVersion = "3"; };
   libasn1c = callPackage ../servers/osmocom/libasn1c/default.nix { };
 
-  libbap = callPackage ../development/libraries/libbap {
-    inherit (ocaml-ng.ocamlPackages_4_14)
-      bap
-      ocaml
-      findlib
-      ctypes
-      ctypes-foreign
-      ;
-  };
-
   libbass = (callPackage ../development/libraries/audio/libbass { }).bass;
   libbass_fx = (callPackage ../development/libraries/audio/libbass { }).bass_fx;
   libbassmidi = (callPackage ../development/libraries/audio/libbass { }).bassmidi;
