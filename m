From: "Shogo Takata" <shogo-takata@st.go.tuat.ac.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] emacs-mozc: init at 3.35.6354
Date: Sun, 14 Jun 2026 15:17:36 +0000
Message-ID: <531687.patch.57d405d5dab8@nixpkgs.nixlore.dev>
In-Reply-To: <531687@nixpkgs.nixlore.dev>
References: <531687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531687/commits/57d405d5dab8b87d780c63002eae21dd0dd3af46
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Split the Emacs helper and Lisp integration from the main Mozc output
while sharing the Bazel vendoring and local Python setup.

Assisted-by: pi (OpenAI GPT-5.6-sol)
---
 .../emacs/elisp-packages/melpa-packages.nix   |  2 +-
 pkgs/by-name/em/emacs-mozc/package.nix        | 85 +++++++++++++++++++
 pkgs/by-name/mo/mozc/package.nix              |  4 -
 3 files changed, 86 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/em/emacs-mozc/package.nix

diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
index 41c82ca37859..08c3b7c79d87 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
@@ -709,7 +709,7 @@ let
           mozc = super.mozc.overrideAttrs (attrs: {
             postPatch = attrs.postPatch or "" + ''
               substituteInPlace src/unix/emacs/mozc.el \
-                --replace '"mozc_emacs_helper"' '"${pkgs.mozc}/bin/mozc_emacs_helper"'
+                --replace-fail '"mozc_emacs_helper"' '"${pkgs.emacs-mozc}/bin/mozc_emacs_helper"'
             '';
           });
 
diff --git a/pkgs/by-name/em/emacs-mozc/package.nix b/pkgs/by-name/em/emacs-mozc/package.nix
new file mode 100644
index 000000000000..4658aad8d311
--- /dev/null
+++ b/pkgs/by-name/em/emacs-mozc/package.nix
@@ -0,0 +1,85 @@
+{
+  lib,
+  python3,
+  stdenv,
+  writableTmpDirAsHomeHook,
+  mozc,
+}:
+let
+  inherit (mozc)
+    version
+    src
+    bazel
+    bazelCommonArgs
+    vendorDeps
+    setupBazelVendor
+    ;
+  pname = "emacs-mozc";
+
+  nativeBuildInputs = [
+    bazel
+    python3
+    writableTmpDirAsHomeHook
+  ];
+
+  bazelArgs = bazelCommonArgs ++ [
+    "unix/emacs:mozc_emacs_helper"
+  ];
+in
+stdenv.mkDerivation {
+  inherit
+    pname
+    version
+    src
+    nativeBuildInputs
+    ;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  env.USE_BAZEL_VERSION = bazel.version;
+  # Work around Bazel's username lookup with sandbox=false and auto-allocate-uids=true.
+  env.USER = "nixbld";
+
+  postPatch = ''
+    cd src
+
+    ${setupBazelVendor vendorDeps}
+
+    substituteInPlace config.bzl \
+      --replace-fail "/usr/lib/mozc" "${mozc}/lib/mozc" \
+      --replace-fail "/usr" "$out"
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    bazel build --lockfile_mode=error --vendor_dir=vendor_dir ${lib.escapeShellArgs bazelArgs}
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm555 bazel-bin/unix/emacs/mozc_emacs_helper "$out/bin/mozc_emacs_helper"
+    install -Dm444 unix/emacs/mozc.el                     "$out/share/emacs/site-lisp/emacs-mozc/mozc.el"
+    install -Dm444 ../LICENSE "$out/share/licenses/$pname/LICENSE"
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    inherit vendorDeps;
+  };
+  meta = {
+    description = "Japanese input method from Google";
+    mainProgram = "mozc_emacs_helper";
+    homepage = "https://github.com/google/mozc";
+    license = lib.licenses.free;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      pineapplehunter
+    ];
+  };
+}
diff --git a/pkgs/by-name/mo/mozc/package.nix b/pkgs/by-name/mo/mozc/package.nix
index 6ca099c81643..1623676c747c 100644
--- a/pkgs/by-name/mo/mozc/package.nix
+++ b/pkgs/by-name/mo/mozc/package.nix
@@ -72,7 +72,6 @@ let
       "--action_env=LIBRARY_PATH=${libraryPath}"
       "gui/tool:mozc_tool"
       "server:mozc_server"
-      "unix/emacs:mozc_emacs_helper"
     ]
     ++ lib.optionals withIbus [
       "renderer/qt:mozc_renderer"
@@ -248,8 +247,6 @@ stdenv.mkDerivation {
 
     install -Dm555 bazel-bin/server/mozc_server "$out/lib/mozc/mozc_server"
     install -Dm555 bazel-bin/gui/tool/mozc_tool "$out/lib/mozc/mozc_tool"
-    install -Dm555 bazel-bin/unix/emacs/mozc_emacs_helper "$out/bin/mozc_emacs_helper"
-    install -Dm444 unix/emacs/mozc.el "$out/share/emacs/site-lisp/emacs-mozc/mozc.el"
   ''
   + lib.optionalString withIbus ''
     install -Dm555 bazel-bin/renderer/qt/mozc_renderer "$out/lib/mozc/mozc_renderer"
@@ -294,7 +291,6 @@ stdenv.mkDerivation {
   meta = {
     isIbusEngine = withIbus;
     description = "Japanese input method from Google";
-    mainProgram = "mozc_emacs_helper";
     homepage = "https://github.com/google/mozc";
     changelog = "https://github.com/google/mozc/releases/tag/${version}";
     license = lib.licenses.free;
