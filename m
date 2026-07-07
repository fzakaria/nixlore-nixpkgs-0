From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] steel: dont set default `STEEL_HOME`
Date: Tue, 07 Jul 2026 16:32:38 +0000
Message-ID: <539326.patch.5a7bb1ad3a5c@nixpkgs.nixlore.dev>
In-Reply-To: <539326@nixpkgs.nixlore.dev>
References: <539326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539326/commits/5a7bb1ad3a5c4e9b352b9cb657aa3b44fc2bd212
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/steel/package.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/by-name/st/steel/package.nix b/pkgs/by-name/st/steel/package.nix
index a4a2417564f2..eec7d26e8a91 100644
--- a/pkgs/by-name/st/steel/package.nix
+++ b/pkgs/by-name/st/steel/package.nix
@@ -5,7 +5,6 @@
   fetchFromGitHub,
   curl,
   pkg-config,
-  makeBinaryWrapper,
   installShellFiles,
   libgit2,
   oniguruma,
@@ -32,7 +31,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [
     curl
-    makeBinaryWrapper
     pkg-config
     rustPlatform.bindgenHook
     installShellFiles
@@ -89,13 +87,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --zsh <($out/bin/steel completions zsh)
   '';
 
-  postFixup = ''
-    wrapProgram $out/bin/steel --set-default STEEL_HOME "$out/lib/steel"
-    wrapProgram $out/bin/steel-language-server --set-default STEEL_HOME "$out/lib/steel"
-    wrapProgram $out/bin/forge --set-default STEEL_HOME "$out/lib/steel"
-    wrapProgram $out/bin/cargo-steel-lib --set-default STEEL_HOME "$out/lib/steel"
-  '';
-
   env = {
     OPENSSL_NO_VENDOR = true;
     RUSTONIG_SYSTEM_LIBONIG = true;
