From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] flow: move to by-name
Date: Mon, 05 Jan 2026 14:23:48 +0000
Message-ID: <477168.patch.046ea5a12b9f@nixpkgs.nixlore.dev>
In-Reply-To: <477168@nixpkgs.nixlore.dev>
References: <477168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477168/commits/046ea5a12b9fc314fae8b575354326f649d19dff
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flow/package.nix              | 71 +++++++++++++++++++
 .../tools/analysis/flow/default.nix           | 64 -----------------
 pkgs/top-level/all-packages.nix               |  8 ---
 3 files changed, 71 insertions(+), 72 deletions(-)
 create mode 100644 pkgs/by-name/fl/flow/package.nix
 delete mode 100644 pkgs/development/tools/analysis/flow/default.nix

diff --git a/pkgs/by-name/fl/flow/package.nix b/pkgs/by-name/fl/flow/package.nix
new file mode 100644
index 000000000000..6699329a4acb
--- /dev/null
+++ b/pkgs/by-name/fl/flow/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  ocaml-ng,
+  dune,
+}:
+
+let
+  ocamlPackages = ocaml-ng.ocamlPackages.overrideScope (
+    self: super: {
+      ppxlib = super.ppxlib.override { version = "0.33.0"; };
+    }
+  );
+in
+stdenv.mkDerivation rec {
+  pname = "flow";
+  version = "0.288.0";
+
+  src = fetchFromGitHub {
+    owner = "facebook";
+    repo = "flow";
+    tag = "v${version}";
+    hash = "sha256-9KApZvjOSwR9wcO7nRmpPf2M5SzmV0Z0bM7O8StqZK0=";
+  };
+
+  makeFlags = [ "FLOW_RELEASE=1" ];
+
+  installPhase = ''
+    install -Dm755 bin/flow $out/bin/flow
+    install -Dm644 resources/shell/bash-completion $out/share/bash-completion/completions/flow
+  '';
+
+  strictDeps = true;
+
+  nativeBuildInputs = with ocamlPackages; [
+    ocaml
+    dune
+    findlib
+    ocamlbuild
+  ];
+
+  buildInputs = (
+    with ocamlPackages;
+    [
+      camlp-streams
+      dtoa
+      fileutils
+      lwt_log
+      lwt_ppx
+      lwt
+      ppx_deriving
+      ppx_gen_rec
+      ppx_let
+      sedlex
+      visitors
+      wtf8
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [ inotify ]
+  );
+
+  meta = {
+    description = "Static type checker for JavaScript";
+    mainProgram = "flow";
+    homepage = "https://flow.org/";
+    changelog = "https://github.com/facebook/flow/blob/v${version}/Changelog.md";
+    license = lib.licenses.mit;
+    platforms = ocamlPackages.ocaml.meta.platforms;
+    maintainers = with lib.maintainers; [ puffnfresh ];
+  };
+}
diff --git a/pkgs/development/tools/analysis/flow/default.nix b/pkgs/development/tools/analysis/flow/default.nix
deleted file mode 100644
index 0fb442737540..000000000000
--- a/pkgs/development/tools/analysis/flow/default.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  ocamlPackages,
-  dune,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "flow";
-  version = "0.288.0";
-
-  src = fetchFromGitHub {
-    owner = "facebook";
-    repo = "flow";
-    tag = "v${version}";
-    hash = "sha256-9KApZvjOSwR9wcO7nRmpPf2M5SzmV0Z0bM7O8StqZK0=";
-  };
-
-  makeFlags = [ "FLOW_RELEASE=1" ];
-
-  installPhase = ''
-    install -Dm755 bin/flow $out/bin/flow
-    install -Dm644 resources/shell/bash-completion $out/share/bash-completion/completions/flow
-  '';
-
-  strictDeps = true;
-
-  nativeBuildInputs = with ocamlPackages; [
-    ocaml
-    dune
-    findlib
-    ocamlbuild
-  ];
-
-  buildInputs = (
-    with ocamlPackages;
-    [
-      camlp-streams
-      dtoa
-      fileutils
-      lwt_log
-      lwt_ppx
-      lwt
-      ppx_deriving
-      ppx_gen_rec
-      ppx_let
-      sedlex
-      visitors
-      wtf8
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [ inotify ]
-  );
-
-  meta = {
-    description = "Static type checker for JavaScript";
-    mainProgram = "flow";
-    homepage = "https://flow.org/";
-    changelog = "https://github.com/facebook/flow/blob/v${version}/Changelog.md";
-    license = lib.licenses.mit;
-    platforms = ocamlPackages.ocaml.meta.platforms;
-    maintainers = with lib.maintainers; [ puffnfresh ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 235eee08a479..b92f9406da3b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6200,14 +6200,6 @@ with pkgs;
     haskellPackages.callPackage ../tools/misc/fffuu { }
   );
 
-  flow = callPackage ../development/tools/analysis/flow {
-    ocamlPackages = ocaml-ng.ocamlPackages.overrideScope (
-      self: super: {
-        ppxlib = super.ppxlib.override { version = "0.33.0"; };
-      }
-    );
-  };
-
   gede = libsForQt5.callPackage ../development/tools/misc/gede { };
 
   gdbgui = python3Packages.callPackage ../development/tools/misc/gdbgui { };
