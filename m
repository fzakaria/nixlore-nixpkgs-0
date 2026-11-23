From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] uutils-hostname: enable structuredAttrs
Date: Mon, 23 Nov 2026 21:24:58 +0000
Message-ID: <592270.patch.1b2bc2db3a61@nixpkgs.nixlore.dev>
In-Reply-To: <592270@nixpkgs.nixlore.dev>
References: <592270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592270/commits/1b2bc2db3a6157133afbee83f26bd74499c99ddb
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uu/uutils-hostname/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/uu/uutils-hostname/package.nix b/pkgs/by-name/uu/uutils-hostname/package.nix
index f9cbe907dd24..f7cd423ec8e4 100644
--- a/pkgs/by-name/uu/uutils-hostname/package.nix
+++ b/pkgs/by-name/uu/uutils-hostname/package.nix
@@ -9,6 +9,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "uutils-hostname";
   version = "0-unstable-2026-05-12";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "uutils";
     repo = "hostname";
@@ -18,7 +20,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-WlXYGvzbdcGb7qWB3L00oJpMZROmKq6zDrtSj6OwtYA=";
 
-  cargoBuildFlags = [ "--package uu_hostname" ];
+  cargoBuildFlags = [ "--package=uu_hostname" ];
 
   passthru.updateScript = nix-update-script {
     extraArgs = [ "--version=branch" ];
