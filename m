From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] katex: add version check
Date: Sun, 23 Aug 2026 11:41:28 +0000
Message-ID: <555719.patch.ae5ad2fe1f92@nixpkgs.nixlore.dev>
In-Reply-To: <555719@nixpkgs.nixlore.dev>
References: <555719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555719/commits/ae5ad2fe1f92efd37dda89d7b3072565c662b7e2
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/katex/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ka/katex/package.nix b/pkgs/by-name/ka/katex/package.nix
index 7a24a45e0d08..62e2bd238af9 100644
--- a/pkgs/by-name/ka/katex/package.nix
+++ b/pkgs/by-name/ka/katex/package.nix
@@ -9,6 +9,7 @@
   nodejs,
   makeBinaryWrapper,
   nix-update-script,
+  versionCheckHook,
 }:
 
 let
@@ -56,6 +57,9 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
