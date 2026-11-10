From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] containeryard: fix build with system aws-lc
Date: Tue, 10 Nov 2026 18:16:19 +0000
Message-ID: <586308.patch.873b4e5c734a@nixpkgs.nixlore.dev>
In-Reply-To: <586308@nixpkgs.nixlore.dev>
References: <586308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586308/commits/873b4e5c734a197070905c129aa1636cb2838f39
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/containeryard/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/co/containeryard/package.nix b/pkgs/by-name/co/containeryard/package.nix
index 923d263fd993..fd33afca960d 100644
--- a/pkgs/by-name/co/containeryard/package.nix
+++ b/pkgs/by-name/co/containeryard/package.nix
@@ -1,5 +1,7 @@
 {
   lib,
+  aws-lc,
+  pkg-config,
   rustPlatform,
   fetchFromGitHub,
   versionCheckHook,
@@ -19,6 +21,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-Ix6KK2pnWkg8sT2c+Y59kIciFfB3BZ7keWwH9w45Myw=";
 
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ aws-lc ];
+
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
