From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] whatweb: add versionCheckHook
Date: Mon, 13 Apr 2026 23:46:55 +0000
Message-ID: <509773.patch.36d07ee4e0d3@nixpkgs.nixlore.dev>
In-Reply-To: <509773@nixpkgs.nixlore.dev>
References: <509773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509773/commits/36d07ee4e0d3c72ced6072eb8fec46a003a5623f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whatweb/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/wh/whatweb/package.nix b/pkgs/by-name/wh/whatweb/package.nix
index 4b2742bf572c..6b82e6cda43d 100644
--- a/pkgs/by-name/wh/whatweb/package.nix
+++ b/pkgs/by-name/wh/whatweb/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   bundlerEnv,
   ruby_3_4,
+  versionCheckHook,
   withMongo ? false,
   withRchardet ? false,
 }:
@@ -70,6 +71,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [ gems ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   installPhase = ''
     runHook preInstall
 
@@ -91,6 +94,8 @@ stdenv.mkDerivation (finalAttrs: {
     withRchardet = withRchardet;
   };
 
+  doInstallCheck = true;
+
   meta = {
     description = "Next generation web scanner";
     longDescription = ''
