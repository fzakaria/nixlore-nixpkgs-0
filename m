From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] octodns: add meta.mainProgram, versionCheckHook
Date: Tue, 31 Mar 2026 02:32:03 +0000
Message-ID: <505165.patch.f84de64faf26@nixpkgs.nixlore.dev>
In-Reply-To: <505165@nixpkgs.nixlore.dev>
References: <505165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505165/commits/f84de64faf26bf81b8ce0ba4153acc8f4b8ac7f4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/octodns/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/oc/octodns/package.nix b/pkgs/by-name/oc/octodns/package.nix
index de37d32adcf9..85ad351daf0b 100644
--- a/pkgs/by-name/oc/octodns/package.nix
+++ b/pkgs/by-name/oc/octodns/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   python3,
   runCommand,
+  versionCheckHook,
 
   # passthru
   octodns,
@@ -49,6 +50,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   pythonImportsCheck = [ "octodns" ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   passthru = {
     providers = lib.recurseIntoAttrs (
       lib.packagesFromDirectoryRecursive {
@@ -73,6 +77,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     homepage = "https://github.com/octodns/octodns";
     changelog = "https://github.com/octodns/octodns/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.mit;
+    mainProgram = "octodns-sync";
     teams = [ lib.teams.octodns ];
   };
 })
