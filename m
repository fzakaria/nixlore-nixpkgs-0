From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jujutsu: build offline documentation
Date: Sat, 02 May 2026 17:42:27 +0000
Message-ID: <515917.patch.01b7bbd4b74a@nixpkgs.nixlore.dev>
In-Reply-To: <515917@nixpkgs.nixlore.dev>
References: <515917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515917/commits/01b7bbd4b74ae97688f49298151fc25ad6817b70
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/jujutsu/package.nix | 26 +++++++++++++++++++++++++-
 1 file changed, 25 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ju/jujutsu/package.nix b/pkgs/by-name/ju/jujutsu/package.nix
index 7732783ae57f..0659c767d2ee 100644
--- a/pkgs/by-name/ju/jujutsu/package.nix
+++ b/pkgs/by-name/ju/jujutsu/package.nix
@@ -10,11 +10,17 @@
   buildPackages,
   nix-update-script,
   versionCheckHook,
+  mkdocs,
+  python3,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "jujutsu";
   version = "0.46.0";
+  outputs = [
+    "out"
+    "doc"
+  ];
 
   src = fetchFromGitHub {
     owner = "jj-vcs";
@@ -27,7 +33,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [
     installShellFiles
-  ];
+    mkdocs
+  ]
+  ++ (with python3.pkgs; [
+    mdx-breakless-lists
+    mdx-truly-sane-lists
+    mike
+    mkdocs-include-markdown-plugin
+    mkdocs-material
+    mkdocs-redirects
+    mkdocs-table-reader-plugin
+  ]);
 
   nativeCheckInputs = [
     gitMinimal
@@ -61,6 +77,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     LIBSSH2_SYS_USE_PKG_CONFIG = "1";
   };
 
+  preBuild = ''
+    mkdocs build -d $name
+  '';
+
   postInstall =
     let
       jj = "${stdenv.hostPlatform.emulator buildPackages} $out/bin/jj";
@@ -74,6 +94,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
         --fish <(COMPLETE=fish ${jj}) \
         --nushell <(${jj} util completion nushell) \
         --zsh <(COMPLETE=zsh ${jj})
+    ''
+    + ''
+      mkdir -p $doc/share/doc
+      mv $name $doc/share/doc
     '';
 
   doInstallCheck = true;
