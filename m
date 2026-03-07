From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jj-pre-push: 0.3.3 -> 0.3.4
Date: Sat, 07 Mar 2026 16:51:30 +0000
Message-ID: <497633.patch.55b6c7e8ed7d@nixpkgs.nixlore.dev>
In-Reply-To: <497633@nixpkgs.nixlore.dev>
References: <497633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497633/commits/55b6c7e8ed7d713cf7a225c9b955bec246fe82ef
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/acarapetis/jj-pre-push/releases/tag/vv0.3.4
---
 pkgs/by-name/jj/jj-pre-push/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/jj/jj-pre-push/package.nix b/pkgs/by-name/jj/jj-pre-push/package.nix
index e6e1193c74a5..b59a82ba12cb 100644
--- a/pkgs/by-name/jj/jj-pre-push/package.nix
+++ b/pkgs/by-name/jj/jj-pre-push/package.nix
@@ -9,23 +9,23 @@
   pre-commit,
 }:
 
-python3Packages.buildPythonApplication rec {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "jj-pre-push";
-  version = "0.3.3";
+  version = "0.3.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "acarapetis";
     repo = "jj-pre-push";
-    tag = "v${version}";
-    hash = "sha256-dZrZjzygT6Q7jIPkasYgJ2uN3eyPQXsg0opksookLYI=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-sj1JM2gcwTRMeEXSozI73LCwxSf69t4u/SmovV7Cyeg=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail "typer-slim" "typer"
     substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.8.2,<0.10.0" "uv_build"
+      --replace-fail "uv_build>=0.8.2,<0.11.0" "uv_build"
   '';
 
   build-system = with python3Packages; [ uv-build ];
@@ -38,6 +38,7 @@ python3Packages.buildPythonApplication rec {
     ++ lib.optionals withPrecommit [ pre-commit ];
 
   nativeBuildInputs = [ installShellFiles ];
+
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd jj-pre-push \
       --bash <($out/bin/jj-pre-push --show-completion bash) \
@@ -45,15 +46,14 @@ python3Packages.buildPythonApplication rec {
       --zsh <($out/bin/jj-pre-push --show-completion zsh)
   '';
 
-  pythonImportsCheck = [
-    "jj_pre_push"
-  ];
+  pythonImportsCheck = [ "jj_pre_push" ];
 
   meta = {
     description = "Run pre-commit.com before `jj git push`";
     homepage = "https://github.com/acarapetis/jj-pre-push";
+    changelog = "https://github.com/acarapetis/jj-pre-push/releases/tag/v${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ xanderio ];
     mainProgram = "jj-pre-push";
   };
-}
+})
