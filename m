From: "Frederic Ruget" <fred@atlant.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prototext: 0.3.0 -> 0.3.3
Date: Mon, 12 Oct 2026 08:01:16 +0000
Message-ID: <573094.patch.82d7533209d7@nixpkgs.nixlore.dev>
In-Reply-To: <573094@nixpkgs.nixlore.dev>
References: <573094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573094/commits/82d7533209d7eb61c84584a89e871acebb427d8b
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/pr/prototext/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pr/prototext/package.nix b/pkgs/by-name/pr/prototext/package.nix
index b1b587f27e46..29ac091f068f 100644
--- a/pkgs/by-name/pr/prototext/package.nix
+++ b/pkgs/by-name/pr/prototext/package.nix
@@ -13,17 +13,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "prototext";
-  version = "0.3.0";
+  version = "0.3.3";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "douzebis";
     repo = "prototools";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ka/Pg/YMrRPYaUO4M1fdevLSPyZ+8XhWYa2EQu3Xq6o=";
+    hash = "sha256-SDgv/vrm7mJs1fjKPsn5zrp9s7rDj3W5qPdNt5OU/PE=";
   };
 
-  cargoHash = "sha256-5DgWKXYzrEB/3l2uDs2vc/VwRMlZ5trwJhor4ZnHEaw=";
+  cargoHash = "sha256-DXbYSztud6x+xWDM2dgwkHr88p1MtBR+122Jxe8axls=";
 
   cargoBuildFlags = [
     "-p"
@@ -44,14 +44,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --bash <(PROTOTEXT_COMPLETE=bash $out/bin/prototext) \
       --zsh <(PROTOTEXT_COMPLETE=zsh $out/bin/prototext) \
       --fish <(PROTOTEXT_COMPLETE=fish $out/bin/prototext)
-    $out/bin/prototext-gen-man $out/share/man/man1
+    PROTOTEXT_GEN_MAN=$out/share/man/man1 $out/bin/prototext
   '';
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
-  # Only v-prefixed release tags: the repository also has workshop tags
-  # (grehack2026-*), which are not versions.
+  # Only v-prefixed release tags
   passthru.updateScript = nix-update-script {
     extraArgs = [
       "--version-regex"
