From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] jj-pre-push: add pre-commit to $PATH by default
Date: Thu, 29 Jan 2026 21:52:46 +0000
Message-ID: <485151.patch.79730099ef07@nixpkgs.nixlore.dev>
In-Reply-To: <485151@nixpkgs.nixlore.dev>
References: <485151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485151/commits/79730099ef07b92c71d03372dddcd7cbbee3383d
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jj/jj-pre-push/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/jj/jj-pre-push/package.nix b/pkgs/by-name/jj/jj-pre-push/package.nix
index 628a905620b3..9b5d9c11c3a7 100644
--- a/pkgs/by-name/jj/jj-pre-push/package.nix
+++ b/pkgs/by-name/jj/jj-pre-push/package.nix
@@ -4,6 +4,9 @@
   python3Packages,
   fetchFromGitHub,
   installShellFiles,
+
+  withPrecommit ? true,
+  pre-commit,
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -22,9 +25,12 @@ python3Packages.buildPythonApplication rec {
     python3Packages.uv-build
   ];
 
-  dependencies = with python3Packages; [
-    typer-slim
-  ];
+  dependencies =
+    with python3Packages;
+    [
+      typer-slim
+    ]
+    ++ lib.optionals withPrecommit [ pre-commit ];
 
   nativeBuildInputs = [ installShellFiles ];
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
