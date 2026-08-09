From: "Christoforus Surjoputro" <christoforus@xendit.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spec-kit: 0.0.90 -> 0.16.1
Date: Sun, 09 Aug 2026 07:05:06 +0000
Message-ID: <550706.patch.9b16b224f618@nixpkgs.nixlore.dev>
In-Reply-To: <550706@nixpkgs.nixlore.dev>
References: <550706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550706/commits/9b16b224f618072ec868b41ce45c007bfbdd7fc7
X-GitHub-Login: 3mp3ri0r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix      |  6 ++++++
 pkgs/by-name/sp/spec-kit/package.nix | 31 +++++++++++++++-------------
 2 files changed, 23 insertions(+), 14 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3df1f85c9829..3b904faef1c5 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -63,6 +63,12 @@
 {
   # keep-sorted start case=no numeric=no block=yes
 
+  "3mp3ri0r" = {
+    email = "christoforus@xendit.co";
+    github = "3mp3ri0r";
+    githubId = 3140815;
+    name = "Christoforus Surjoputro";
+  };
   _0b11stan = {
     name = "Tristan Auvinet Pinaudeau";
     email = "tristan@tic.sh";
diff --git a/pkgs/by-name/sp/spec-kit/package.nix b/pkgs/by-name/sp/spec-kit/package.nix
index 1c3d33667716..3005c3a5429a 100644
--- a/pkgs/by-name/sp/spec-kit/package.nix
+++ b/pkgs/by-name/sp/spec-kit/package.nix
@@ -7,13 +7,13 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "spec-kit";
-  version = "0.0.90";
+  version = "0.16.1";
 
   src = fetchFromGitHub {
     owner = "github";
     repo = "spec-kit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ulAii6//DT9uqLxYk6qmX6dwWWjhuARbBmjH5u1YGGM=";
+    hash = "sha256-Js/yEO63OG4rZ32Vm5qGDOFlVnitxqr/NIIQS6kwdRs=";
   };
 
   pyproject = true;
@@ -22,17 +22,17 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hatchling
   ];
 
-  dependencies =
-    with python3Packages;
-    [
-      typer
-      rich
-      httpx
-      platformdirs
-      readchar
-      truststore
-    ]
-    ++ httpx.optional-dependencies.socks;
+  dependencies = with python3Packages; [
+    click
+    json5
+    packaging
+    pathspec
+    platformdirs
+    pyyaml
+    readchar
+    rich
+    typer
+  ];
 
   pythonImportsCheck = [
     "specify_cli"
@@ -45,7 +45,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
     homepage = "https://github.com/github/spec-kit";
     changelog = "https://github.com/github/spec-kit/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ luochen1990 ];
+    maintainers = [
+      lib.maintainers.luochen1990
+      lib.maintainers."3mp3ri0r"
+    ];
     mainProgram = "specify";
   };
 })
