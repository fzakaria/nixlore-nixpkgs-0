From: "Angel J" <78835633+Iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] bws: cleanup
Date: Sat, 16 May 2026 03:22:20 +0000
Message-ID: <520709.patch.bca089e3b36d@nixpkgs.nixlore.dev>
In-Reply-To: <520709@nixpkgs.nixlore.dev>
References: <520709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520709/commits/bca089e3b36d9ea89e0a41f9f86d7b0e79bf6a6a
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bw/bws/package.nix | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/bw/bws/package.nix b/pkgs/by-name/bw/bws/package.nix
index 496caad3f474..8a228b165879 100644
--- a/pkgs/by-name/bw/bws/package.nix
+++ b/pkgs/by-name/bw/bws/package.nix
@@ -11,14 +11,14 @@
   perl,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "bws";
   version = "1.0.0";
 
   src = fetchFromGitHub {
     owner = "bitwarden";
     repo = "sdk";
-    rev = "bws-v${version}";
+    tag = "bws-v${finalAttrs.version}";
     hash = "sha256-acS4yKppvIBiwBMoa5Ero4G9mUf8OLG/TbrZOolAwuc=";
   };
 
@@ -55,18 +55,17 @@ rustPlatform.buildRustPackage rec {
   ];
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    installShellCompletion --cmd bws \
-      --bash <($out/bin/bws completions bash) \
-      --fish <($out/bin/bws completions fish) \
-      --zsh <($out/bin/bws completions zsh)
+    for shell in bash fish zsh; do
+      installShellCompletion --cmd bws --"$shell" <($out/bin/bws completions "$shell")
+    done
   '';
 
   meta = {
-    changelog = "https://github.com/bitwarden/sdk/blob/${src.rev}/crates/bws/CHANGELOG.md";
     description = "Bitwarden Secrets Manager CLI";
     homepage = "https://bitwarden.com/help/secrets-manager-cli/";
+    changelog = "https://github.com/bitwarden/sdk-sm/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.unfree; # BITWARDEN SOFTWARE DEVELOPMENT KIT LICENSE AGREEMENT
-    mainProgram = "bws";
     maintainers = with lib.maintainers; [ iamanaws ];
+    mainProgram = "bws";
   };
-}
+})
