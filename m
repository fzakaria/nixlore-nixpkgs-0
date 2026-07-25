From: "Johan Larsson" <johan@jolars.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] panache: enable install check
Date: Sat, 25 Jul 2026 19:10:06 +0000
Message-ID: <545712.patch.ca7451712638@nixpkgs.nixlore.dev>
In-Reply-To: <545712@nixpkgs.nixlore.dev>
References: <545712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545712/commits/ca7451712638d8ce12528625356ed95c9669d521
X-GitHub-Login: jolars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

versionCheckHook only runs when doInstallCheck is set.
---
 pkgs/by-name/pa/panache/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pa/panache/package.nix b/pkgs/by-name/pa/panache/package.nix
index 1a8079e31d46..c73b5cbc290c 100644
--- a/pkgs/by-name/pa/panache/package.nix
+++ b/pkgs/by-name/pa/panache/package.nix
@@ -26,6 +26,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
+  doInstallCheck = true;
 
   postInstall = ''
     installShellCompletion --cmd panache \
