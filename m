From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] noctalia: run versionCheckHook
Date: Fri, 04 Sep 2026 17:10:32 +0000
Message-ID: <559962.patch.cc19db175e16@nixpkgs.nixlore.dev>
In-Reply-To: <559962@nixpkgs.nixlore.dev>
References: <559962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559962/commits/cc19db175e16629455f9bf2e51809dbe03f1586a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 39b29a23c7ec0170095cecbefd634d7b0f44bed5)
---
 pkgs/by-name/no/noctalia/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/no/noctalia/package.nix b/pkgs/by-name/no/noctalia/package.nix
index a11c7f1cbcf9..4975e0787460 100644
--- a/pkgs/by-name/no/noctalia/package.nix
+++ b/pkgs/by-name/no/noctalia/package.nix
@@ -12,6 +12,7 @@
   makeBinaryWrapper,
   autoAddDriverRunpath,
   installShellFiles,
+  versionCheckHook,
 
   # libraries
   cairo,
@@ -159,6 +160,12 @@ stdenv.mkDerivation (finalAttrs: {
     gitMinimal
   ];
 
+  doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
