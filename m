From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] orpie: migrate to by-name
Date: Wed, 28 Jan 2026 16:01:03 +0000
Message-ID: <484768.patch.3a31a2d8017b@nixpkgs.nixlore.dev>
In-Reply-To: <484768@nixpkgs.nixlore.dev>
References: <484768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484768/commits/3a31a2d8017bb8494daa1bed0cd6c061eff189c9
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/orpie/default.nix  | 37 ----------------------
 pkgs/applications/misc/orpie/prefix.patch | 11 -------
 pkgs/by-name/or/orpie/package.nix         | 38 +++++++++++++++++++++++
 pkgs/by-name/or/orpie/prefix.patch        | 11 +++++++
 pkgs/top-level/all-packages.nix           |  4 ---
 5 files changed, 49 insertions(+), 52 deletions(-)
 delete mode 100644 pkgs/applications/misc/orpie/default.nix
 delete mode 100644 pkgs/applications/misc/orpie/prefix.patch
 create mode 100644 pkgs/by-name/or/orpie/package.nix
 create mode 100644 pkgs/by-name/or/orpie/prefix.patch

diff --git a/pkgs/applications/misc/orpie/default.nix b/pkgs/applications/misc/orpie/default.nix
deleted file mode 100644
index 8c99c0830ca0..000000000000
--- a/pkgs/applications/misc/orpie/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  ocamlPackages,
-}:
-
-ocamlPackages.buildDunePackage rec {
-  pname = "orpie";
-  version = "1.6.1";
-
-  src = fetchFromGitHub {
-    owner = "pelzlpj";
-    repo = "orpie";
-    tag = "release-${version}";
-    sha256 = "sha256-LwhH2BO4p8Y8CB2pNkl2heIR7yh42erdTcDsxgy1ouc=";
-  };
-
-  patches = [ ./prefix.patch ];
-
-  preConfigure = ''
-    substituteInPlace src/orpie/install.ml.in --replace '@prefix@' $out
-  '';
-
-  nativeBuildInputs = [ ocamlPackages.camlp5 ];
-  buildInputs = with ocamlPackages; [
-    curses
-    num
-    gsl
-  ];
-
-  meta = {
-    inherit (src.meta) homepage;
-    description = "Curses-based RPN calculator";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ obadz ];
-  };
-}
diff --git a/pkgs/applications/misc/orpie/prefix.patch b/pkgs/applications/misc/orpie/prefix.patch
deleted file mode 100644
index 41e72ca6d616..000000000000
--- a/pkgs/applications/misc/orpie/prefix.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/src/orpie/dune	2021-10-05 06:09:09.040120000 +0200
-+++ b/src/orpie/dune	2021-10-05 06:10:06.568418512 +0200
-@@ -18,7 +18,7 @@
- ; Support $PREFIX for overriding installation location
- (rule
-   (targets install.ml)
--  (action (run %{project_root}/scripts/compute_prefix subst %{deps} %{targets}))
-+  (action (copy# %{deps} %{targets}))
-   (deps (file install.ml.in)))
- 
- 
diff --git a/pkgs/by-name/or/orpie/package.nix b/pkgs/by-name/or/orpie/package.nix
new file mode 100644
index 000000000000..1ae43afa229c
--- /dev/null
+++ b/pkgs/by-name/or/orpie/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  fetchFromGitHub,
+  ocaml-ng,
+}:
+
+ocaml-ng.ocamlPackages_4_14.buildDunePackage rec {
+  pname = "orpie";
+  version = "1.6.1";
+
+  src = fetchFromGitHub {
+    owner = "pelzlpj";
+    repo = "orpie";
+    tag = "release-${version}";
+    sha256 = "sha256-LwhH2BO4p8Y8CB2pNkl2heIR7yh42erdTcDsxgy1ouc=";
+  };
+
+  patches = [ ./prefix.patch ];
+
+  preConfigure = ''
+    substituteInPlace src/orpie/install.ml.in --replace '@prefix@' $out
+  '';
+
+  nativeBuildInputs = [ ocaml-ng.ocamlPackages_4_14.camlp5 ];
+  buildInputs = with ocaml-ng.ocamlPackages_4_14; [
+    curses
+    num
+    gsl
+
+  ];
+
+  meta = {
+    inherit (src.meta) homepage;
+    description = "Curses-based RPN calculator";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ obadz ];
+  };
+}
diff --git a/pkgs/by-name/or/orpie/prefix.patch b/pkgs/by-name/or/orpie/prefix.patch
new file mode 100644
index 000000000000..41e72ca6d616
--- /dev/null
+++ b/pkgs/by-name/or/orpie/prefix.patch
@@ -0,0 +1,11 @@
+--- a/src/orpie/dune	2021-10-05 06:09:09.040120000 +0200
++++ b/src/orpie/dune	2021-10-05 06:10:06.568418512 +0200
+@@ -18,7 +18,7 @@
+ ; Support $PREFIX for overriding installation location
+ (rule
+   (targets install.ml)
+-  (action (run %{project_root}/scripts/compute_prefix subst %{deps} %{targets}))
++  (action (copy# %{deps} %{targets}))
+   (deps (file install.ml.in)))
+ 
+ 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 399ff44754ac..435f22938d63 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11064,10 +11064,6 @@ with pkgs;
 
   openrazer-daemon = python3Packages.toPythonApplication python3Packages.openrazer-daemon;
 
-  orpie = callPackage ../applications/misc/orpie {
-    ocamlPackages = ocaml-ng.ocamlPackages_4_14;
-  };
-
   osmscout-server = libsForQt5.callPackage ../applications/misc/osmscout-server {
     protobuf = protobuf_21.override {
       abseil-cpp = abseil-cpp_202103.override {
