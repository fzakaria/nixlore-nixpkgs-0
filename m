From: "IanHollow" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode: add meta.mainDarwinApp
Date: Sat, 28 Nov 2026 07:51:59 +0000
Message-ID: <594472.patch.e4d4c28121ee@nixpkgs.nixlore.dev>
In-Reply-To: <594472@nixpkgs.nixlore.dev>
References: <594472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594472/commits/e4d4c28121ee40a942c26352bce0b80751c740b1
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6.2-sol)
---
 pkgs/applications/editors/vscode/vscode.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/vscode.nix b/pkgs/applications/editors/vscode/vscode.nix
index bae96ba0a48a..dfadcea41344 100644
--- a/pkgs/applications/editors/vscode/vscode.nix
+++ b/pkgs/applications/editors/vscode/vscode.nix
@@ -52,14 +52,15 @@ let
 
   # This is used for VS Code - Remote SSH test
   rev = "661626d0e72f97806550790a98fb87116c9db825";
+  longName = "Visual Studio Code" + lib.optionalString isInsiders " - Insiders";
 in
 buildVscode {
   pname = "vscode" + lib.optionalString isInsiders "-insiders";
 
   executableName = "code" + lib.optionalString isInsiders "-insiders";
-  longName = "Visual Studio Code" + lib.optionalString isInsiders " - Insiders";
   shortName = "Code" + lib.optionalString isInsiders " - Insiders";
   inherit
+    longName
     version
     rev
     commandLineArgs
@@ -103,6 +104,7 @@ buildVscode {
   meta = {
     description = "Code editor developed by Microsoft";
     mainProgram = "code";
+    mainDarwinApp = "${longName}.app";
     longDescription = ''
       Code editor developed by Microsoft. It includes support for debugging,
       embedded Git control, syntax highlighting, intelligent code completion,
