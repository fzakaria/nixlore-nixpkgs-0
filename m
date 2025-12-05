From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] reaction: add versionCheckHook
Date: Fri, 05 Dec 2025 06:28:37 +0000
Message-ID: <468019.patch.3e6e83db9a9d@nixpkgs.nixlore.dev>
In-Reply-To: <468019@nixpkgs.nixlore.dev>
References: <468019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468019/commits/3e6e83db9a9d8a0907201a7f26370d537ae37c69
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/re/reaction/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/reaction/package.nix b/pkgs/by-name/re/reaction/package.nix
index 3a14ac5a7add..6302d5ea6b8d 100644
--- a/pkgs/by-name/re/reaction/package.nix
+++ b/pkgs/by-name/re/reaction/package.nix
@@ -4,8 +4,9 @@
   nixosTests,
   rustPlatform,
   fetchFromGitLab,
-  nix-update-script,
+  versionCheckHook,
   installShellFiles,
+  nix-update-script,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "reaction";
@@ -53,6 +54,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     install -Dm444 config/example* config/README.md $out/share/examples
   '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
   passthru.updateScript = nix-update-script { };
   passthru.tests = { inherit (nixosTests) reaction reaction-firewall; };
 
