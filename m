From: "NaCNO" <popply.soma@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mozc: make ibus dependency optional (opt-in)
Date: Mon, 26 Jan 2026 02:04:09 +0000
Message-ID: <483843.patch.2549b02fff44@nixpkgs.nixlore.dev>
In-Reply-To: <483843@nixpkgs.nixlore.dev>
References: <483843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483843/commits/2549b02fff441e03438e28c087eed1413c876750
X-GitHub-Login: nacno-toporiame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2605.section.md |  2 ++
 pkgs/by-name/mo/mozc-ut/package.nix  |  2 ++
 pkgs/by-name/mo/mozc/package.nix     | 41 ++++++++++++++++++++++++----
 pkgs/top-level/all-packages.nix      |  3 +-
 4 files changed, 41 insertions(+), 7 deletions(-)

diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
index 977257a4f513..b214dc89f01d 100644
--- a/doc/release-notes/rl-2605.section.md
+++ b/doc/release-notes/rl-2605.section.md
@@ -76,6 +76,8 @@
 
 - `mercure` has been update to `0.21.4` (or later). Version [0.21.0](https://github.com/dunglas/mercure/releases/v0.21.0) and [0.21.2](https://github.com/dunglas/mercure/releases/tag/v0.21.2) introduce breaking changes to the package.
 
+- `mozc` and `mozc-ut` no longer contains the IBus front-end, which are now provided by `ibus-engines.mozc` and `ibus-engines.mozc-ut`.
+
 - `n8n` has been updated to version 2. You can find the breaking changes here: https://docs.n8n.io/2-0-breaking-changes/.
 
 - `gurk-rs` has been updated from `0.6.4` to `0.8.0`. Version `0.8.0` includes breaking changes. For more information read the [release notes for 0.8.0](https://github.com/boxdot/gurk-rs/releases/tag/v0.8.0).
diff --git a/pkgs/by-name/mo/mozc-ut/package.nix b/pkgs/by-name/mo/mozc-ut/package.nix
index a758f1e8d622..fca5b658ebbf 100644
--- a/pkgs/by-name/mo/mozc-ut/package.nix
+++ b/pkgs/by-name/mo/mozc-ut/package.nix
@@ -8,8 +8,10 @@
   mozcdic-ut-place-names,
   mozcdic-ut-skk-jisyo,
   mozcdic-ut-sudachidict,
+  withIbus ? false,
 }:
 mozc.override {
+  inherit withIbus;
   dictionaries = [
     mozcdic-ut-alt-cannadic
     mozcdic-ut-edict2
diff --git a/pkgs/by-name/mo/mozc/package.nix b/pkgs/by-name/mo/mozc/package.nix
index b0eb6f71c01c..b0c67f16d820 100644
--- a/pkgs/by-name/mo/mozc/package.nix
+++ b/pkgs/by-name/mo/mozc/package.nix
@@ -7,6 +7,7 @@
   protobuf_27,
   bazel_7,
   ibus,
+  withIbus ? false,
   unzip,
   xdg-utils,
   jp-zip-codes,
@@ -36,9 +37,9 @@ buildBazelPackage rec {
   ];
 
   buildInputs = [
-    ibus
     qt6.qtbase
-  ];
+  ]
+  ++ lib.optional withIbus ibus;
 
   dontAddBazelOpts = true;
   removeRulesCC = false;
@@ -65,7 +66,18 @@ buildBazelPackage rec {
     "opt"
   ];
 
-  bazelTargets = [ "package" ];
+  bazelTargets = [
+    "unix/icons"
+    "gui/tool:mozc_tool"
+    "server:mozc_server"
+    "unix/emacs:mozc_emacs_helper"
+    "unix/emacs:mozc.el"
+    "renderer/qt:mozc_renderer"
+  ]
+  ++ lib.optionals withIbus [
+    "unix/ibus:gen_mozc_xml"
+    "unix/ibus:ibus_mozc"
+  ];
 
   postPatch = ''
     # replace protobuf with our own
@@ -89,8 +101,25 @@ buildBazelPackage rec {
   buildAttrs.installPhase = ''
     runHook preInstall
 
-    unzip bazel-bin/unix/mozc.zip -x "tmp/*" -d /
-
+    install -Dm555 "bazel-bin/server/mozc_server"           "$out/lib/mozc/mozc_server"
+    install -Dm555 "bazel-bin/renderer/qt/mozc_renderer"    "$out/lib/mozc/mozc_renderer"
+    install -Dm555 "bazel-bin/gui/tool/mozc_tool"           "$out/lib/mozc/mozc_tool"
+    install -Dm555 "bazel-bin/unix/emacs/mozc_emacs_helper" "$out/bin/mozc_emacs_helper"
+    install -Dm444 "unix/emacs/mozc.el"                     "$out/share/emacs/site-lisp/emacs-mozc/mozc.el"
+    install -d "$out/share/icons/mozc/"
+    unzip bazel-bin/unix/icons.zip -d "$out/share/icons/mozc/"
+  ''
+  + (lib.optionalString withIbus ''
+    install -Dm555 "bazel-bin/unix/ibus/ibus_mozc"          "$out/lib/ibus-mozc/ibus-engine-mozc"
+    install -Dm555 "bazel-bin/unix/ibus/mozc.xml"           "$out/share/ibus/components/mozc.xml"
+    install -d "$out/share/ibus-mozc/"
+    for icon in $out/share/icons/mozc/*.png
+    do
+      cp $icon $out/share/ibus-mozc/
+    done
+    mv $out/share/ibus-mozc/{mozc,product_icon}.png
+  '')
+  + ''
     # create a desktop file for gnome-control-center
     # copied from ubuntu
     mkdir -p $out/share/applications
@@ -102,7 +131,7 @@ buildBazelPackage rec {
   '';
 
   meta = {
-    isIbusEngine = true;
+    isIbusEngine = withIbus;
     description = "Japanese input method from Google";
     mainProgram = "mozc_emacs_helper";
     homepage = "https://github.com/google/mozc";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 344288d86e77..2dbcdfcd19cb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2236,7 +2236,8 @@ with pkgs;
 
     m17n = callPackage ../tools/inputmethods/ibus-engines/ibus-m17n { };
 
-    inherit mozc mozc-ut;
+    mozc = mozc.override { withIbus = true; };
+    mozc-ut = mozc-ut.override { withIbus = true; };
 
     openbangla-keyboard = libsForQt5.callPackage ../applications/misc/openbangla-keyboard {
       withIbusSupport = true;
