From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-graph: use libgit2, modernize
Date: Tue, 06 Oct 2026 23:44:03 +0000
Message-ID: <571106.patch.ba73dd79a137@nixpkgs.nixlore.dev>
In-Reply-To: <571106@nixpkgs.nixlore.dev>
References: <571106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571106/commits/ba73dd79a137f01b20417a3a18c452db1e77d5de
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/gi/git-graph/package.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/by-name/gi/git-graph/package.nix b/pkgs/by-name/gi/git-graph/package.nix
index 68a6020b7537..1c2dd845083e 100644
--- a/pkgs/by-name/gi/git-graph/package.nix
+++ b/pkgs/by-name/gi/git-graph/package.nix
@@ -3,12 +3,18 @@
   rustPlatform,
   fetchFromGitHub,
   stdenv,
+  pkg-config,
+  libgit2,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "git-graph";
   version = "0.8.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "git-bahn";
     repo = "git-graph";
@@ -18,6 +24,19 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-MGa9QKCEu7t3y7AKAm++/8+C+PjAY1dFAFIxpr4c9ks=";
 
+  env.LIBGIT2_NO_VENDOR = 1;
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ libgit2 ];
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
+  versionCheckKeepEnvironment = [ "HOME" ];
+  doInstallCheck = true;
+
   meta = {
     description = "Command line tool to show clear git graphs arranged for your branching model";
     homepage = "https://github.com/git-bahn/git-graph";
