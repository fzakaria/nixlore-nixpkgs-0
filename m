From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] helix: build offline documentation
Date: Mon, 03 Nov 2025 13:55:26 +0000
Message-ID: <458103.patch.a4b4785390ee@nixpkgs.nixlore.dev>
In-Reply-To: <458103@nixpkgs.nixlore.dev>
References: <458103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458103/commits/a4b4785390eee73eda1e4fd05cf34ad91e7b0a74
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/helix/package.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/he/helix/package.nix b/pkgs/by-name/he/helix/package.nix
index 24807a948a21..aadb208723c4 100644
--- a/pkgs/by-name/he/helix/package.nix
+++ b/pkgs/by-name/he/helix/package.nix
@@ -2,6 +2,7 @@
   fetchzip,
   lib,
   rustPlatform,
+  mdbook,
   git,
   installShellFiles,
   versionCheckHook,
@@ -11,6 +12,10 @@
 rustPlatform.buildRustPackage (final: {
   pname = "helix";
   version = "25.07.1";
+  outputs = [
+    "out"
+    "doc"
+  ];
 
   # This release tarball includes source code for the tree-sitter grammars,
   # which is not ordinarily part of the repository.
@@ -25,20 +30,26 @@ rustPlatform.buildRustPackage (final: {
   nativeBuildInputs = [
     git
     installShellFiles
+    mdbook
   ];
 
   env.HELIX_DEFAULT_RUNTIME = "${placeholder "out"}/lib/runtime";
 
+  postBuild = ''
+    mdbook build book -d ../book-html
+  '';
+
   postInstall = ''
     # not needed at runtime
     rm -r runtime/grammars/sources
 
-    mkdir -p $out/lib
+    mkdir -p $out/lib $doc/share/doc
     cp -r runtime $out/lib
     installShellCompletion contrib/completion/hx.{bash,fish,zsh}
     mkdir -p $out/share/{applications,icons/hicolor/256x256/apps}
     cp contrib/Helix.desktop $out/share/applications
     cp contrib/helix.png $out/share/icons/hicolor/256x256/apps
+    cp -r book-html $doc/share/doc/$name
   '';
 
   nativeInstallCheckInputs = [
