From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-shell: fix build
Date: Tue, 18 Nov 2025 07:55:53 +0000
Message-ID: <462814.patch.b0c718c0a32a@nixpkgs.nixlore.dev>
In-Reply-To: <462814@nixpkgs.nixlore.dev>
References: <462814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462814/commits/b0c718c0a32aabecb09e69279829f3dfad3b48ad
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/aws-shell/package.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/aw/aws-shell/package.nix b/pkgs/by-name/aw/aws-shell/package.nix
index dd12a68629ab..748fcd502e49 100644
--- a/pkgs/by-name/aw/aws-shell/package.nix
+++ b/pkgs/by-name/aw/aws-shell/package.nix
@@ -2,6 +2,7 @@
   python3Packages,
   lib,
   fetchFromGitHub,
+  fetchPypi,
   awscli,
   writableTmpDirAsHomeHook,
 }:
@@ -29,12 +30,16 @@ python3Packages.buildPythonApplication rec {
     configobj
     awscli
     (prompt-toolkit.overrideAttrs (old: {
-      src = fetchFromGitHub {
-        owner = "prompt-toolkit";
-        repo = "python-prompt-toolkit";
-        rev = "refs/tags/1.0.18"; # Need >=1.0.0,<1.1.0
-        hash = "sha256-mt/fIubkpeVc7vhAaTk0pXZXI8JzB7n2MzXqgqK0wE4=";
+      src = fetchPypi {
+        pname = "prompt_toolkit";
+        version = "1.0.18";
+        hash = "sha256-3U/KAsgGlJetkxotCZFMaw0bUBUc6Ha8Fb3kx0cJASY=";
       };
+      postPatch = null;
+      propagatedBuildInputs = old.propagatedBuildInputs ++ [
+        wcwidth
+        six
+      ];
     }))
   ];
 
