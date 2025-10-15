From: "Pascal Bach" <pascal.bach@nextrem.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] welle-io: backport cmake 3.16 upgrade patch
Date: Wed, 15 Oct 2025 09:29:04 +0000
Message-ID: <452200.patch.cad80497fe23@nixpkgs.nixlore.dev>
In-Reply-To: <452200@nixpkgs.nixlore.dev>
References: <452200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452200/commits/cad80497fe23fa165c4bf83983f30a794ad217db
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/welle-io/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/applications/radio/welle-io/default.nix b/pkgs/applications/radio/welle-io/default.nix
index 7437974e5ba0..ba6a49a7e710 100644
--- a/pkgs/applications/radio/welle-io/default.nix
+++ b/pkgs/applications/radio/welle-io/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   pkg-config,
   wrapQtAppsHook,
@@ -32,6 +33,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-+xjwvxFrv++XF6Uhm/ZwkseuToz3LtqCfTD18GiwNyw=";
   };
 
+  patches = [
+    # https://github.com/AlbrechtL/welle.io/pull/853
+    (fetchpatch {
+      name = "cmake3_16.patch";
+      url = "https://github.com/AlbrechtL/welle.io/commit/c7581c251b5fe2408b45365e0f2c5efc7f01fd19.patch";
+      hash = "sha256-e282lwCstwsRFGCtFT39CBn1jTvkA9bxa5t6Nk8mc98=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     pkg-config
