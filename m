From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ov: fix riscv64-linux build
Date: Sun, 12 Jul 2026 10:51:54 +0000
Message-ID: <541011.patch.99f4dba39300@nixpkgs.nixlore.dev>
In-Reply-To: <541011@nixpkgs.nixlore.dev>
References: <541011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541011/commits/99f4dba393008a932f48ac4449d5a0fa1a4adc66
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ov/ov/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ov/ov/package.nix b/pkgs/by-name/ov/ov/package.nix
index 619af6e5ab06..a56f48355e4c 100644
--- a/pkgs/by-name/ov/ov/package.nix
+++ b/pkgs/by-name/ov/ov/package.nix
@@ -1,9 +1,11 @@
 {
   lib,
   stdenv,
+  buildPackages,
   buildGoModule,
   fetchFromGitHub,
   installShellFiles,
+  buildDocs ? buildPackages.pandoc.compiler.bootstrapAvailable,
   pandoc,
   makeWrapper,
   testers,
@@ -34,14 +36,14 @@ buildGoModule (finalAttrs: {
 
   nativeBuildInputs = [
     installShellFiles
-    pandoc
     makeWrapper
-  ];
+  ]
+  ++ lib.optionals buildDocs [ pandoc ];
 
   outputs = [
     "out"
-    "doc"
-  ];
+  ]
+  ++ lib.optionals buildDocs [ "doc" ];
 
   postInstall =
     lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
@@ -55,6 +57,8 @@ buildGoModule (finalAttrs: {
       cp $src/ov-less.yaml $out/share/$name/less-config.yaml
       makeWrapper $out/bin/ov $out/bin/ov-less --add-flags "--config $out/share/$name/less-config.yaml"
 
+    ''
+    + lib.optionalString buildDocs ''
       mkdir -p $doc/share/doc/$name
       pandoc -s < $src/README.md > $doc/share/doc/$name/README.html
       mkdir -p $doc/share/$name
