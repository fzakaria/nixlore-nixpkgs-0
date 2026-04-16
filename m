From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] plakar: install manpages
Date: Thu, 16 Apr 2026 08:56:03 +0000
Message-ID: <510533.patch.c9a8fd04308b@nixpkgs.nixlore.dev>
In-Reply-To: <510533@nixpkgs.nixlore.dev>
References: <510533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510533/commits/c9a8fd04308bd51034e15c5bc942bcfc5bb5e952
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plakar/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/pl/plakar/package.nix b/pkgs/by-name/pl/plakar/package.nix
index 4019d180a71c..341a80de29a6 100644
--- a/pkgs/by-name/pl/plakar/package.nix
+++ b/pkgs/by-name/pl/plakar/package.nix
@@ -3,6 +3,7 @@
   lib,
   buildGo125Module,
   fetchFromGitHub,
+  installShellFiles,
   fuse,
 }:
 buildGo125Module (finalAttrs: {
@@ -22,6 +23,10 @@ buildGo125Module (finalAttrs: {
     fuse
   ];
 
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
   checkFlags =
     let
       skippedTests = [
@@ -35,6 +40,10 @@ buildGo125Module (finalAttrs: {
     in
     [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
 
+  postInstall = ''
+    installManPage $(find $src -regex '.*\.[0-9]$')
+  '';
+
   meta = {
     mainProgram = "plakar";
     description = "Encrypted, queryable backups for engineers based on an immutable data store and portable archives";
