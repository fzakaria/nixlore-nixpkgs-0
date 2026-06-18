From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixfmt-tree: fix passthru
Date: Thu, 18 Jun 2026 04:29:31 +0000
Message-ID: <532870.patch.ff3c08584919@nixpkgs.nixlore.dev>
In-Reply-To: <532870@nixpkgs.nixlore.dev>
References: <532870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532870/commits/ff3c08584919712dae9e8982358d0502e05213f4
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

allows nixfmt-tree.check to be used
---
 pkgs/by-name/ni/nixfmt-tree/package.nix | 116 ++++++++++++------------
 1 file changed, 59 insertions(+), 57 deletions(-)

diff --git a/pkgs/by-name/ni/nixfmt-tree/package.nix b/pkgs/by-name/ni/nixfmt-tree/package.nix
index 2d5c3a7f1422..fd6a2de90225 100644
--- a/pkgs/by-name/ni/nixfmt-tree/package.nix
+++ b/pkgs/by-name/ni/nixfmt-tree/package.nix
@@ -54,7 +54,7 @@ let
       '' allRuntimeInputs;
   };
 in
-treefmtWithConfig.overrideAttrs {
+treefmtWithConfig.overrideAttrs (prevAttrs: {
   meta = {
     mainProgram = "treefmt";
     description = "Official Nix formatter zero-setup starter using treefmt";
@@ -118,63 +118,65 @@ treefmtWithConfig.overrideAttrs {
     platforms = lib.platforms.all;
   };
 
-  passthru.tests.simple =
-    runCommand "nixfmt-tree-test-simple"
-      {
-        nativeBuildInputs = [
-          git
-          nixfmt-tree
-          writableTmpDirAsHomeHook
-        ];
-      }
-      ''
-        git config --global user.email "nix-builder@nixos.org"
-        git config --global user.name "Nix Builder"
-
-        cat > unformatted.nix <<EOF
-        let to = "be formatted"; in to
-        EOF
-
-        cat > formatted.nix <<EOF
-        let
-          to = "be formatted";
-        in
-        to
-        EOF
-
-        mkdir -p repo
-        (
-          cd repo
-          mkdir dir
-          cp ../unformatted.nix a.nix
-          cp ../unformatted.nix dir/b.nix
-
-          git init
-          git add .
-          git commit -m "Initial commit"
-
-          treefmt dir
-          if [[ "$(<dir/b.nix)" != "$(<../formatted.nix)" ]]; then
-            echo "File dir/b.nix was not formatted properly after dir was requested to be formatted"
-            exit 1
-          elif [[ "$(<a.nix)" != "$(<../unformatted.nix)" ]]; then
-            echo "File a.nix was formatted when only dir was requested to be formatted"
-            exit 1
-          fi
-
+  passthru = prevAttrs.passthru // {
+    tests.simple =
+      runCommand "nixfmt-tree-test-simple"
+        {
+          nativeBuildInputs = [
+            git
+            nixfmt-tree
+            writableTmpDirAsHomeHook
+          ];
+        }
+        ''
+          git config --global user.email "nix-builder@nixos.org"
+          git config --global user.name "Nix Builder"
+
+          cat > unformatted.nix <<EOF
+          let to = "be formatted"; in to
+          EOF
+
+          cat > formatted.nix <<EOF
+          let
+            to = "be formatted";
+          in
+          to
+          EOF
+
+          mkdir -p repo
           (
-            cd dir
-            treefmt
+            cd repo
+            mkdir dir
+            cp ../unformatted.nix a.nix
+            cp ../unformatted.nix dir/b.nix
+
+            git init
+            git add .
+            git commit -m "Initial commit"
+
+            treefmt dir
+            if [[ "$(<dir/b.nix)" != "$(<../formatted.nix)" ]]; then
+              echo "File dir/b.nix was not formatted properly after dir was requested to be formatted"
+              exit 1
+            elif [[ "$(<a.nix)" != "$(<../unformatted.nix)" ]]; then
+              echo "File a.nix was formatted when only dir was requested to be formatted"
+              exit 1
+            fi
+
+            (
+              cd dir
+              treefmt
+            )
+
+            if [[ "$(<a.nix)" != "$(<../formatted.nix)" ]]; then
+              echo "File a.nix was not formatted properly after running treefmt without arguments in dir"
+              exit 1
+            fi
           )
 
-          if [[ "$(<a.nix)" != "$(<../formatted.nix)" ]]; then
-            echo "File a.nix was not formatted properly after running treefmt without arguments in dir"
-            exit 1
-          fi
-        )
-
-        echo "Success!"
+          echo "Success!"
 
-        touch $out
-      '';
-}
+          touch $out
+        '';
+  };
+})
