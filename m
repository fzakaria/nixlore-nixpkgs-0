From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ssh-tools: patch script shebangs
Date: Wed, 21 Jan 2026 12:04:57 +0000
Message-ID: <482265.patch.2ad8d6dd8112@nixpkgs.nixlore.dev>
In-Reply-To: <482265@nixpkgs.nixlore.dev>
References: <482265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482265/commits/2ad8d6dd8112e27229a8aafb0295432ca8262f87
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ed470cb1847752bc26e9e658758b7356bb93b581)
---
 pkgs/by-name/ss/ssh-tools/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ss/ssh-tools/package.nix b/pkgs/by-name/ss/ssh-tools/package.nix
index b6e7ad60e011..e8fc72f3d4e4 100644
--- a/pkgs/by-name/ss/ssh-tools/package.nix
+++ b/pkgs/by-name/ss/ssh-tools/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  bash,
   buildGoModule,
   fetchFromGitea,
   installShellFiles,
@@ -14,7 +15,7 @@ buildGoModule rec {
     domain = "codeberg.org";
     owner = "vaporup";
     repo = "ssh-tools";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-ZMjpc2zjvuLJES5ixEHvo7oAx1JGzy60LzN09Ykn/54=";
   };
 
@@ -27,7 +28,10 @@ buildGoModule rec {
 
   nativeBuildInputs = [ installShellFiles ];
 
-  buildInputs = [ perl ];
+  buildInputs = [
+    bash
+    perl
+  ];
 
   postInstall = ''
     install cmd/{bash,perl}/ssh-*/ssh-* -t $out/bin
