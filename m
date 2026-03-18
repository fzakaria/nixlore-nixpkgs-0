From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] miro: env.RUSTFLAGS -> libcosmicAppHook
Date: Wed, 18 Mar 2026 16:45:42 +0000
Message-ID: <501071.patch.33beb863948e@nixpkgs.nixlore.dev>
In-Reply-To: <501071@nixpkgs.nixlore.dev>
References: <501071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501071/commits/33beb863948e8d20196e0eff879cbe7720454757
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/miro/package.nix | 18 ++----------------
 1 file changed, 2 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/mi/miro/package.nix b/pkgs/by-name/mi/miro/package.nix
index 8e234870e376..4bd122dfa231 100644
--- a/pkgs/by-name/mi/miro/package.nix
+++ b/pkgs/by-name/mi/miro/package.nix
@@ -2,11 +2,9 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  libcosmicAppHook,
   pkg-config,
   fontconfig,
-  wayland,
-  libxkbcommon,
-  libglvnd,
   versionCheckHook,
   nix-update-script,
 }:
@@ -26,26 +24,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [
     rustPlatform.bindgenHook
+    libcosmicAppHook
     pkg-config
   ];
 
   buildInputs = [
-    wayland
     fontconfig
-    libxkbcommon
-    libglvnd
   ];
 
-  env.RUSTFLAGS = toString (
-    map (a: "-C link-arg=${a}") [
-      "-Wl,--push-state,--no-as-needed"
-      "-lEGL"
-      "-lwayland-client"
-      "-lxkbcommon"
-      "-Wl,--pop-state"
-    ]
-  );
-
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
