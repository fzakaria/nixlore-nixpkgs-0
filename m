From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] renovate: use versionCheckHook
Date: Sun, 06 Dec 2026 11:24:29 +0000
Message-ID: <598285.patch.13d479aad01e@nixpkgs.nixlore.dev>
In-Reply-To: <598285@nixpkgs.nixlore.dev>
References: <598285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598285/commits/13d479aad01eb40a44b75bff82e22aeac2952458
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/renovate/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/re/renovate/package.nix b/pkgs/by-name/re/renovate/package.nix
index c586679ac6e5..79962f5dacfe 100644
--- a/pkgs/by-name/re/renovate/package.nix
+++ b/pkgs/by-name/re/renovate/package.nix
@@ -14,6 +14,7 @@
   nix-update-script,
   yq-go,
   cctools,
+  versionCheckHook,
 }:
 
 let
@@ -52,6 +53,9 @@ stdenv.mkDerivation (finalAttrs: {
     cctools # contains libtool, required by better-sqlite3
   ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
