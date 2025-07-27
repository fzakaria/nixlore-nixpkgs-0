From: "henrik" <henrik@laxhuber.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] codex: slim down dependencies
Date: Sun, 27 Jul 2025 19:35:40 +0000
Message-ID: <428916.patch.2dfd443beb8f@nixpkgs.nixlore.dev>
In-Reply-To: <428916@nixpkgs.nixlore.dev>
References: <428916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428916/commits/2dfd443beb8f1166fd10ff63f684a4ec0854379b
X-GitHub-Login: he-la
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codex/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
index 966cb1212a2e..74696339ce9a 100644
--- a/pkgs/by-name/co/codex/package.nix
+++ b/pkgs/by-name/co/codex/package.nix
@@ -9,8 +9,8 @@
   stdenv,
   installShellFiles,
   installShellCompletions ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
-  git,
-  makeWrapper,
+  gitMinimal,
+  makeBinWrapper,
   python3,
   xdg-utils,
 }:
@@ -33,14 +33,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeBuildInputs = [
     installShellFiles
     pkg-config
-    makeWrapper
+    makeBinWrapper
   ];
   buildInputs = [
     openssl
   ];
 
   nativeCheckInputs = [
-    git
+    gitMinimal
   ];
   checkFlags = [
     "--skip=keeps_previous_response_id_between_tasks" # Requires network access
