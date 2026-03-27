From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libdng: enable strictDeps, fix cross compilation
Date: Fri, 27 Mar 2026 20:22:57 +0000
Message-ID: <504221.patch.d50b6f378ab8@nixpkgs.nixlore.dev>
In-Reply-To: <504221@nixpkgs.nixlore.dev>
References: <504221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504221/commits/d50b6f378ab8bb4cea47bf6c7db569090bb34a89
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pkg-config is needed to locate `scdoc`.
fixes `nix-build -A pkgsCross.aarch64-multiplatform.libdng`
---
 pkgs/by-name/li/libdng/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/li/libdng/package.nix b/pkgs/by-name/li/libdng/package.nix
index 84560352eb36..a8e1d9b789fe 100644
--- a/pkgs/by-name/li/libdng/package.nix
+++ b/pkgs/by-name/li/libdng/package.nix
@@ -26,6 +26,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-2Kwz5K37I3HnnKePyY4nKYwnGHP09vr6IThiuKd3EfQ=";
   };
 
+  depsBuildBuild = [
+    pkg-config
+  ];
+
   nativeBuildInputs = [
     meson
     ninja
@@ -39,6 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   doCheck = true;
+  strictDeps = true;
 
   meta = {
     changelog = "https://gitlab.com/megapixels-org/libdng/-/tags/${finalAttrs.src.tag}";
