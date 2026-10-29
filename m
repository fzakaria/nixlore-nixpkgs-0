From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] commitizen: move versionCheckHook to nativeInstallCheckInputs
Date: Thu, 29 Oct 2026 02:32:56 +0000
Message-ID: <580350.patch.9ce504d357c6@nixpkgs.nixlore.dev>
In-Reply-To: <580350@nixpkgs.nixlore.dev>
References: <580350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580350/commits/9ce504d357c615eb244987475c111629ec539a84
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/commitizen/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/commitizen/package.nix b/pkgs/by-name/co/commitizen/package.nix
index 3ca1088fa2f8..4d49159a650a 100644
--- a/pkgs/by-name/co/commitizen/package.nix
+++ b/pkgs/by-name/co/commitizen/package.nix
@@ -55,7 +55,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   nativeCheckInputs = [
     gitMinimal
-    versionCheckHook
     writableTmpDirAsHomeHook
   ]
   ++ (with python3Packages; [
@@ -68,8 +67,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     pytestCheckHook
   ]);
 
-  versionCheckProgramArg = "version";
-
   pythonImportsCheck = [ "commitizen" ];
 
   # The tests require a functional git installation
@@ -99,6 +96,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
         --fish <(${register-python-argcomplete} --shell fish $out/bin/cz)
     '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "version";
+
   passthru = {
     updateScript = nix-update-script { };
   };
