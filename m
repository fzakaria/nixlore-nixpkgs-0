From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tlparse: fix build with system oniguruma
Date: Tue, 10 Nov 2026 16:15:21 +0000
Message-ID: <586219.patch.275c160e735b@nixpkgs.nixlore.dev>
In-Reply-To: <586219@nixpkgs.nixlore.dev>
References: <586219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586219/commits/275c160e735be936d9f8253fbaea3fe0d3f21e81
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tlparse/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/tlparse/default.nix b/pkgs/development/python-modules/tlparse/default.nix
index df745047cba2..74ec70116a55 100644
--- a/pkgs/development/python-modules/tlparse/default.nix
+++ b/pkgs/development/python-modules/tlparse/default.nix
@@ -3,6 +3,8 @@
   buildPythonPackage,
   fetchFromGitHub,
   rustPlatform,
+  pkg-config,
+  oniguruma,
   pytestCheckHook,
   versionCheckHook,
 }:
@@ -30,6 +32,10 @@ buildPythonPackage (finalAttrs: {
     rustPlatform.maturinBuildHook
   ];
 
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ oniguruma ];
+
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
@@ -40,6 +46,8 @@ buildPythonPackage (finalAttrs: {
       version
       src
       cargoHash
+      nativeBuildInputs
+      buildInputs
       ;
   };
 
