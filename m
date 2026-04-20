From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] todoman: 4.6.0 -> 4.7.0
Date: Mon, 20 Apr 2026 19:23:33 +0000
Message-ID: <511844.patch.fa7eda094267@nixpkgs.nixlore.dev>
In-Reply-To: <511844@nixpkgs.nixlore.dev>
References: <511844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511844/commits/fa7eda0942670bd183837f9e36a63089c01ded66
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fish completion has been added in this release.
---
 pkgs/by-name/to/todoman/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/to/todoman/package.nix b/pkgs/by-name/to/todoman/package.nix
index 3abcd2678439..0685938e884d 100644
--- a/pkgs/by-name/to/todoman/package.nix
+++ b/pkgs/by-name/to/todoman/package.nix
@@ -10,14 +10,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "todoman";
-  version = "4.6.0";
+  version = "4.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pimutils";
     repo = "todoman";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WMIXPPtW1227iDXLqG/JIYdNp5bxHxTlqpFtcIvZ8Aw=";
+    hash = "sha256-dlTV9x8ofxffM55fIJxxavagaTWx+UseK8ECBExxf78=";
   };
 
   nativeBuildInputs = [
@@ -74,9 +74,10 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   '';
 
   postInstall = ''
-    installShellCompletion --bash contrib/completion/bash/_todo
-    substituteInPlace contrib/completion/zsh/_todo --replace "jq " "${lib.getExe jq} "
-    installShellCompletion --zsh contrib/completion/zsh/_todo
+    substituteInPlace contrib/completion/zsh/_todo --replace-fail "jq " "${lib.getExe jq} "
+    installShellCompletion --bash contrib/completion/bash/_todo \
+                           --zsh contrib/completion/zsh/_todo \
+                           --fish contrib/completion/fish/todo.fish
   '';
 
   disabledTests = [
