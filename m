From: "Muddyblack" <70057554+Muddyblack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixdatifier, nixdatifier-cli: enable strictDeps and __structuredAttrs
Date: Wed, 14 Oct 2026 21:49:21 +0000
Message-ID: <574161.patch.d927fb6b9f38@nixpkgs.nixlore.dev>
In-Reply-To: <574161@nixpkgs.nixlore.dev>
References: <574161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574161/commits/d927fb6b9f385a4f7a1500fc8e93abd01a9ef11b
X-GitHub-Login: Muddyblack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixdatifier-cli/package.nix |  6 +++
 pkgs/by-name/ni/nixdatifier/package.nix     | 44 ++++++++++++---------
 2 files changed, 31 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/ni/nixdatifier-cli/package.nix b/pkgs/by-name/ni/nixdatifier-cli/package.nix
index 21ef372e52bb..b333c75aa475 100644
--- a/pkgs/by-name/ni/nixdatifier-cli/package.nix
+++ b/pkgs/by-name/ni/nixdatifier-cli/package.nix
@@ -52,11 +52,17 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/package";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     makeWrapper
     installShellFiles
   ];
 
+  # patchShebangs of the shell helpers
+  buildInputs = [ bash ];
+
   dontConfigure = true;
   dontBuild = true;
 
diff --git a/pkgs/by-name/ni/nixdatifier/package.nix b/pkgs/by-name/ni/nixdatifier/package.nix
index de366e900fb7..cf758a6c47ac 100644
--- a/pkgs/by-name/ni/nixdatifier/package.nix
+++ b/pkgs/by-name/ni/nixdatifier/package.nix
@@ -36,6 +36,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/standalone";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     qt6.wrapQtAppsHook
@@ -43,31 +46,34 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    # patchShebangs of the shell helpers
+    bash
     qt6.qtbase
     qt6.qtdeclarative
     qt6.qtsvg
   ];
 
   qtWrapperArgs = [
-    "--suffix PATH : ${
-      lib.makeBinPath [
-        bash
-        jq
-        git
-        curl
-        coreutils
-        util-linux
-        findutils
-        gnugrep
-        gnused
-        gawk
-        inotify-tools
-        libnotify
-        direnv
-        fzf
-        chafa
-      ]
-    }"
+    "--suffix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [
+      bash
+      jq
+      git
+      curl
+      coreutils
+      util-linux
+      findutils
+      gnugrep
+      gnused
+      gawk
+      inotify-tools
+      libnotify
+      direnv
+      fzf
+      chafa
+    ])
   ];
 
   postInstall = ''
