From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] gita: 0.16.6.1 -> 0.16.8.2
Date: Wed, 03 Dec 2025 02:46:06 +0000
Message-ID: <467355.patch.e3a68e76f6d3@nixpkgs.nixlore.dev>
In-Reply-To: <467355@nixpkgs.nixlore.dev>
References: <467355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467355/commits/e3a68e76f6d3bdaa534b6f814893345381a0a5d0
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nosarthur/gita/compare/v0.16.6.1...v0.16.8.2
Release: https://github.com/nosarthur/gita/releases/tag/v0.16.8.2
---
 pkgs/by-name/gi/gita/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gi/gita/package.nix b/pkgs/by-name/gi/gita/package.nix
index e62487aff2b0..145455e1efbf 100644
--- a/pkgs/by-name/gi/gita/package.nix
+++ b/pkgs/by-name/gi/gita/package.nix
@@ -6,19 +6,19 @@
 }:
 
 python3Packages.buildPythonApplication rec {
-  version = "0.16.6.1";
+  version = "0.16.8.2";
   format = "setuptools";
   pname = "gita";
 
   src = fetchFromGitHub {
-    sha256 = "sha256-kPyk13yd4rc63Nh73opuHsCTj4DgYAVfro8To96tteA=";
+    sha256 = "sha256-JzfGj17YCYXmpGV2jSsGLsG1oqO5ynj7r3u/mkSBRBg=";
     rev = "v${version}";
     repo = "gita";
     owner = "nosarthur";
   };
 
   dependencies = with python3Packages; [
-    pyyaml
+    argcomplete
     setuptools
   ];
 
@@ -28,8 +28,8 @@ python3Packages.buildPythonApplication rec {
   doCheck = false;
 
   postInstall = ''
-    installShellCompletion --bash --name gita ${src}/.gita-completion.bash
-    installShellCompletion --zsh --name gita ${src}/.gita-completion.zsh
+    installShellCompletion --bash --name gita auto-completion/bash/.gita-completion.bash
+    installShellCompletion --zsh --name gita auto-completion/zsh/.gita-completion.zsh
   '';
 
   meta = {
