From: "Vivek Revankar" <vivek@master-hax.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slumber: fix build
Date: Tue, 10 Nov 2026 07:24:13 +0000
Message-ID: <585962.patch.5d229e5429fd@nixpkgs.nixlore.dev>
In-Reply-To: <585962@nixpkgs.nixlore.dev>
References: <585962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585962/commits/5d229e5429fdfd74be2b5b97a2b5878f4eebd79e
X-GitHub-Login: master-hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slumber/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/sl/slumber/package.nix b/pkgs/by-name/sl/slumber/package.nix
index 28e543b8cf2b..ecd14566ff7d 100644
--- a/pkgs/by-name/sl/slumber/package.nix
+++ b/pkgs/by-name/sl/slumber/package.nix
@@ -2,6 +2,10 @@
   lib,
   fetchFromGitHub,
   rustPlatform,
+  pkg-config,
+  zstd,
+  aws-lc,
+  sqlite,
   versionCheckHook,
   nix-update-script,
 }:
@@ -19,6 +23,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-9iA60MSiKMojmPppyyuLV1UVHM76teygOY3fxwMIkrg=";
 
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    aws-lc
+    sqlite
+    zstd
+  ];
+
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
