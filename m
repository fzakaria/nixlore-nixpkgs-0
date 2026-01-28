From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@cachix.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crate2nix: 0.14.1 -> 0.15.0
Date: Wed, 28 Jan 2026 19:30:07 +0000
Message-ID: <484825.patch.7be7848a46e0@nixpkgs.nixlore.dev>
In-Reply-To: <484825@nixpkgs.nixlore.dev>
References: <484825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484825/commits/7be7848a46e0149dfe841ca4c0872f82aadbece2
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/nix-community/crate2nix/releases/tag/0.15.0

Co-Authored-By: Claude Opus 4.5 <noreply@anthropic.com>
---
 pkgs/by-name/cr/crate2nix/package.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/cr/crate2nix/package.nix b/pkgs/by-name/cr/crate2nix/package.nix
index 347bf5eb39b5..762f3bd811b3 100644
--- a/pkgs/by-name/cr/crate2nix/package.nix
+++ b/pkgs/by-name/cr/crate2nix/package.nix
@@ -11,18 +11,18 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "crate2nix";
-  version = "0.14.1";
+  version = "0.15.0";
 
   src = fetchFromGitHub {
     owner = "nix-community";
     repo = "crate2nix";
     rev = version;
-    hash = "sha256-esWhRnt7FhiYq0CcIxw9pvH+ybOQmWBfHYMtleaMhBE=";
+    hash = "sha256-SUuruvw1/moNzCZosHaa60QMTL+L9huWdsCBN6XZIic=";
   };
 
   sourceRoot = "${src.name}/crate2nix";
 
-  cargoHash = "sha256-Du6RAe4Ax3KK90h6pQEtF75Wdniz+IqF2/TXHA9Ytbw=";
+  cargoHash = "sha256-q/nPKNXZ1eJijeTBXA6Uuz235p+Q1uilXY5a/s8btMM=";
 
   nativeBuildInputs = [
     makeWrapper
@@ -42,11 +42,10 @@ rustPlatform.buildRustPackage rec {
         ]
       }
 
-      for shell in bash zsh fish
-      do
-        $out/bin/crate2nix completions -s $shell
-        installShellCompletion crate2nix.$shell || installShellCompletion --$shell _crate2nix
-      done
+    $out/bin/crate2nix completions -s bash
+    $out/bin/crate2nix completions -s zsh
+    $out/bin/crate2nix completions -s fish
+    installShellCompletion --bash crate2nix.bash --zsh _crate2nix --fish crate2nix.fish
   '';
 
   meta = {
