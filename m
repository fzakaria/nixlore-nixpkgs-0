From: "Tobias Langendorf" <junglerobba@jngl.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmux-sessionizer: 0.6.0 -> 0.6.1
Date: Sat, 30 May 2026 07:54:43 +0000
Message-ID: <525865.patch.a449f0cb10a2@nixpkgs.nixlore.dev>
In-Reply-To: <525865@nixpkgs.nixlore.dev>
References: <525865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525865/commits/a449f0cb10a2550823d2f6336481c19f5e18ecd6
X-GitHub-Login: junglerobba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

git added to nativeCheckInputs because tests now require a git
executable.
---
 pkgs/by-name/tm/tmux-sessionizer/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tm/tmux-sessionizer/package.nix b/pkgs/by-name/tm/tmux-sessionizer/package.nix
index ee100a6377d7..fbf09f182422 100644
--- a/pkgs/by-name/tm/tmux-sessionizer/package.nix
+++ b/pkgs/by-name/tm/tmux-sessionizer/package.nix
@@ -6,19 +6,20 @@
   rustPlatform,
   stdenv,
   versionCheckHook,
+  git,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tmux-sessionizer";
-  version = "0.6.0";
+  version = "0.6.1";
 
   src = fetchFromGitHub {
     owner = "jrmoulton";
     repo = "tmux-sessionizer";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-pRf381gxyf4leoEfSZKb5foVYYdVEsxuaTU27mbd46o=";
+    hash = "sha256-u2PfLFwqO+VFPWeFumrAJWZjK9JMZF/v0pB0uJ8jfq8=";
   };
 
-  cargoHash = "sha256-AJqlzLr6MDFfPssSFMxslxFFuPVxoQGcuG7sZeu+8pg=";
+  cargoHash = "sha256-YVR1m1cosymAKgcsgxSA/iIIF+AJfA92Ibapw0AMfoE=";
 
   nativeInstallCheckInputs = [
     versionCheckHook
@@ -31,6 +32,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     installShellFiles
   ];
 
+  nativeCheckInputs = [
+    git
+  ];
+
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd tms \
       --bash <(COMPLETE=bash $out/bin/tms) \
