From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] vim: fix cygwin build
Date: Tue, 30 Sep 2025 16:25:08 +0000
Message-ID: <447520.patch.e0700a1a5850@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/e0700a1a58507b33e2f506a907b2096961f0f9bf
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/default.nix | 32 ++++++++++++++---------
 1 file changed, 19 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/editors/vim/default.nix b/pkgs/applications/editors/vim/default.nix
index 809e9808b1be..d10513080d25 100644
--- a/pkgs/applications/editors/vim/default.nix
+++ b/pkgs/applications/editors/vim/default.nix
@@ -78,20 +78,26 @@ stdenv.mkDerivation {
     substituteInPlace src/which.sh --replace '$PATH' '$HOST_PATH'
   '';
 
-  postInstall = ''
-    ln -s $out/bin/vim $out/bin/vi
-    mkdir -p $out/share/vim
-    cp "${vimrc}" $out/share/vim/vimrc
+  postInstall =
+    let
+      exeSuffix = stdenv.hostPlatform.extensions.executable;
+    in
+    ''
+      ln -s $out/bin/vim${exeSuffix} $out/bin/vi
+      mkdir -p $out/share/vim
+      cp "${vimrc}" $out/share/vim/vimrc
 
-    # Prevent bugs in the upstream makefile from silently failing and missing outputs.
-    # Some of those are build-time requirements for other packages.
-    for tool in ex xxd vi view vimdiff; do
-      if [ ! -e "$out/bin/$tool" ]; then
-        echo "ERROR: install phase did not install '$tool'."
-        exit 1
-      fi
-    done
-  '';
+      # Prevent bugs in the upstream makefile from silently failing and missing outputs.
+      # Some of those are build-time requirements for other packages.
+      for tool in ex xxd${exeSuffix} vi view vimdiff; do
+        if [ ! -e "$out/bin/$tool" ]; then
+          echo "ERROR: install phase did not install '$tool'."
+          exit 1
+        fi
+      done
+    '';
+
+  allowedImpureDLLs = [ "USER32.dll" ];
 
   __impureHostDeps = [ "/dev/ptmx" ];
 }
