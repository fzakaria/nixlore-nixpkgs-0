From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] oci-cli: implement version check
Date: Tue, 17 Mar 2026 08:38:45 +0000
Message-ID: <500664.patch.a609ef1413d6@nixpkgs.nixlore.dev>
In-Reply-To: <500664@nixpkgs.nixlore.dev>
References: <500664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500664/commits/a609ef1413d6fd8603281ff7beca2482d4ae2d23
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/oci-cli/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/oc/oci-cli/package.nix b/pkgs/by-name/oc/oci-cli/package.nix
index 3153bacce25b..7b5a62c7c004 100644
--- a/pkgs/by-name/oc/oci-cli/package.nix
+++ b/pkgs/by-name/oc/oci-cli/package.nix
@@ -4,6 +4,7 @@
   python3,
   installShellFiles,
   nix-update-script,
+  versionCheckHook,
 }:
 
 let
@@ -100,6 +101,8 @@ py.pkgs.buildPythonApplication rec {
     "oci_cli"
   ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
@@ -109,6 +112,7 @@ py.pkgs.buildPythonApplication rec {
       asl20 # or
       upl
     ];
+    mainProgram = "oci";
     maintainers = with lib.maintainers; [
       ilian
       FKouhai
