From: "Louis Thevenet" <louis.tvnt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vault-tasks: 0.13.0 -> 1.0.0
Date: Mon, 05 Jan 2026 15:19:43 +0000
Message-ID: <477181.patch.95f74db283f1@nixpkgs.nixlore.dev>
In-Reply-To: <477181@nixpkgs.nixlore.dev>
References: <477181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477181/commits/95f74db283f19dc28bc995de8dc6d402844de386
X-GitHub-Login: louis-thevenet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vault-tasks/package.nix | 27 +++++++++++++------------
 1 file changed, 14 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/va/vault-tasks/package.nix b/pkgs/by-name/va/vault-tasks/package.nix
index 3fbe4a5a4533..7338add60379 100644
--- a/pkgs/by-name/va/vault-tasks/package.nix
+++ b/pkgs/by-name/va/vault-tasks/package.nix
@@ -5,22 +5,20 @@
   stdenv,
   buildPackages,
   installShellFiles,
+  versionCheckHook,
   nix-update-script,
 }:
-let
-  version = "0.13.0";
-in
-rustPlatform.buildRustPackage {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "vault-tasks";
-  inherit version;
+  version = "1.0.0";
   src = fetchFromGitHub {
     owner = "louis-thevenet";
     repo = "vault-tasks";
-    rev = "v${version}";
-    hash = "sha256-XWeY2l82n51O4/LKPOJZOXf7PCRPOUshFg832iDvmuA=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-vNAqytsApQSxKbPFVeKdevtGiplOhFHO83eXJ5YheFk=";
   };
 
-  cargoHash = "sha256-znc2oKpovsXyrUhKvBVMorv7yWM39xNgaNDiq/5I6Dg=";
+  cargoHash = "sha256-srlEkNQ84gNI9qPZmPdZwcoJC9Knf0jEmldLrxQIEWA=";
 
   nativeBuildInputs = [
     installShellFiles
@@ -42,12 +40,15 @@ rustPlatform.buildRustPackage {
       export HOME="$(mktemp -d)"
 
       installShellCompletion --cmd vault-tasks \
-        --bash <(${vault-tasks}/bin/vault-tasks generate-completions bash) \
-        --fish <(${vault-tasks}/bin/vault-tasks generate-completions fish) \
-        --zsh <(${vault-tasks}/bin/vault-tasks generate-completions zsh)
+        --bash <(${vault-tasks}/bin/vault-tasks-tui generate-completions bash) \
+        --fish <(${vault-tasks}/bin/vault-tasks-tui generate-completions fish) \
+        --zsh <(${vault-tasks}/bin/vault-tasks-tui generate-completions zsh)
     ''
   );
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
   passthru.updateScript = nix-update-script { };
 
   meta = {
@@ -58,7 +59,7 @@ rustPlatform.buildRustPackage {
     '';
     homepage = "https://github.com/louis-thevenet/vault-tasks";
     license = lib.licenses.mit;
-    mainProgram = "vault-tasks";
+    mainProgram = "vault-tasks-tui";
     maintainers = with lib.maintainers; [ louis-thevenet ];
   };
-}
+})
