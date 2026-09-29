From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimUtils.buildVimPlugin: respect installPhase
Date: Tue, 29 Sep 2026 18:43:46 +0000
Message-ID: <568346.patch.a4bde52557e6@nixpkgs.nixlore.dev>
In-Reply-To: <568346@nixpkgs.nixlore.dev>
References: <568346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568346/commits/a4bde52557e6c0f8ae8d2b2060bcb1b857e0c015
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildVimPlugin always set its own installPhase, so one passed to it
never ran and the plugin silently got the whole source tree instead.
Use the caller's installPhase when set, like trivialBuild and
buildGoModule do, and keep the current one as the default. Plugins
that don't set installPhase are unchanged.
---
 .../vim/plugins/utils/build-vim-plugin.nix    | 15 ++++++------
 pkgs/test/vim/default.nix                     | 23 +++++++++++++++++++
 2 files changed, 31 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/utils/build-vim-plugin.nix b/pkgs/applications/editors/vim/plugins/utils/build-vim-plugin.nix
index 1faf3bf64c02..a9d023b6c491 100644
--- a/pkgs/applications/editors/vim/plugins/utils/build-vim-plugin.nix
+++ b/pkgs/applications/editors/vim/plugins/utils/build-vim-plugin.nix
@@ -38,15 +38,16 @@
             postInstall
             ;
 
-          installPhase = ''
-            runHook preInstall
+          installPhase =
+            attrs.installPhase or ''
+              runHook preInstall
 
-            target=$out/${rtpPath}/${path}
-            mkdir -p $out/${rtpPath}
-            ${lib.optionalString (!(attrs.dontUnpack or false)) "cp -r . $target"}
+              target=$out/${rtpPath}/${path}
+              mkdir -p $out/${rtpPath}
+              ${lib.optionalString (!(attrs.dontUnpack or false)) "cp -r . $target"}
 
-            runHook postInstall
-          '';
+              runHook postInstall
+            '';
 
           meta = {
             platforms = lib.platforms.all;
diff --git a/pkgs/test/vim/default.nix b/pkgs/test/vim/default.nix
index 4b0c770f0a85..0aca91410695 100644
--- a/pkgs/test/vim/default.nix
+++ b/pkgs/test/vim/default.nix
@@ -73,4 +73,27 @@ lib.recurseIntoAttrs {
       ) == [ ];
     # testing is done during evaluation above so this derivation is irrelevant
     vim-full;
+
+  test_vim_plugin_install_phase =
+    let
+      plugin = vimUtils.buildVimPlugin {
+        pname = "vim-plugin-install-phase-test";
+        version = "0";
+        src = pkgs.runCommand "vim-plugin-install-phase-test-src" { } ''
+          mkdir -p $out/plugin $out/extra
+          touch $out/plugin/probe.vim $out/extra/unwanted
+        '';
+        installPhase = ''
+          runHook preInstall
+          mkdir -p $out
+          cp -r plugin $out/
+          runHook postInstall
+        '';
+      };
+    in
+    pkgs.runCommand "vim-plugin-install-phase-test" { } ''
+      test -f ${plugin}/plugin/probe.vim
+      test ! -e ${plugin}/extra
+      mkdir -p "$out"
+    '';
 }
