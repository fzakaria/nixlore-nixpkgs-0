From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jaq: generate manpage
Date: Wed, 21 Oct 2026 16:49:36 +0000
Message-ID: <576922.patch.e33bd3ea5106@nixpkgs.nixlore.dev>
In-Reply-To: <576922@nixpkgs.nixlore.dev>
References: <576922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576922/commits/e33bd3ea5106ab51e5a75218684d06b299af0436
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3e9762275ca1038c00f70f0bdda698891ef010d0)
---
 pkgs/by-name/ja/jaq/package.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/by-name/ja/jaq/package.nix b/pkgs/by-name/ja/jaq/package.nix
index d1f63072b49b..3a6b6aaf2f9a 100644
--- a/pkgs/by-name/ja/jaq/package.nix
+++ b/pkgs/by-name/ja/jaq/package.nix
@@ -5,6 +5,7 @@
   versionCheckHook,
   nix-update-script,
   runCommand,
+  jotdown,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -26,6 +27,20 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
   doInstallCheck = true;
 
+  nativeBuildInputs = [
+    jotdown # for manpage
+  ];
+
+  postBuild = ''
+    pushd docs || true
+    make jaq.1
+    popd
+  '';
+
+  postInstall = ''
+    install -D docs/jaq.1 -t $out/share/man/man1
+  '';
+
   passthru = {
     updateScript = nix-update-script {
       extraArgs = [ "--version-regex=^v(\\d+\\.\\d+\\.\\d+)$" ];
