From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ukmm: 0.17.1 -> 0.17.3
Date: Thu, 19 Nov 2026 00:54:04 +0000
Message-ID: <590183.patch.9f8eed57efc0@nixpkgs.nixlore.dev>
In-Reply-To: <590183@nixpkgs.nixlore.dev>
References: <590183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590183/commits/9f8eed57efc07ebacafd6df8168b7187dae5285b
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/uk/ukmm/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/uk/ukmm/package.nix b/pkgs/by-name/uk/ukmm/package.nix
index 265cfd6f99c8..8abee2cbb242 100644
--- a/pkgs/by-name/uk/ukmm/package.nix
+++ b/pkgs/by-name/uk/ukmm/package.nix
@@ -6,6 +6,7 @@
   cmake,
   pkg-config,
   wrapGAppsHook3,
+  aws-lc,
   libglvnd,
   libxkbcommon,
   openssl,
@@ -17,25 +18,27 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ukmm";
-  version = "0.17.1";
+  version = "0.17.3";
 
   src = fetchFromGitHub {
     owner = "NiceneNerd";
     repo = "ukmm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1qhBBa6Mzo8XqvzwiHKnP0W9Oo26nvMiwZTzRAnLtfs=";
+    hash = "sha256-6oScJDuxEfYNfrWL2kakTs3wKNju8mcGb7SozR9berc=";
   };
 
-  cargoHash = "sha256-I39SPTBH4JUx5z65eD2w2ntWKfjWSxweSco6QE9V5sM=";
+  cargoHash = "sha256-L55bxQLoeaPELhDhxyYSQBtNs4IYlNPebryhy6SgH6E=";
 
   nativeBuildInputs = [
     cmake
     pkg-config
+    rustPlatform.bindgenHook
     wrapGAppsHook3
     copyDesktopItems
   ];
 
   buildInputs = [
+    aws-lc
     libglvnd
     libxkbcommon
     openssl
