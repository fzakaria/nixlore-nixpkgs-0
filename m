From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gmobile: fix `LIBEXECDIR` being exported in public header
Date: Mon, 01 Jun 2026 16:17:01 +0000
Message-ID: <526766.patch.1f3725c857aa@nixpkgs.nixlore.dev>
In-Reply-To: <526766@nixpkgs.nixlore.dev>
References: <526766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526766/commits/1f3725c857aa7d24c4c9855185002d398ae70384
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ad4dd07eb657831f1216582e013903697c1ac586)
---
 pkgs/by-name/gm/gmobile/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/gm/gmobile/package.nix b/pkgs/by-name/gm/gmobile/package.nix
index 1f2641503406..85fd4cf3e380 100644
--- a/pkgs/by-name/gm/gmobile/package.nix
+++ b/pkgs/by-name/gm/gmobile/package.nix
@@ -13,6 +13,7 @@
   udevCheckHook,
   vala,
   nix-update-script,
+  fetchpatch2,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -28,6 +29,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-RXkH+48WzACgNcIROlSTSO4l/ujWVHJDG+Xtk4k7Rdw=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      name = "dont-set-libexecdir.patch";
+      url = "https://gitlab.gnome.org/World/Phosh/gmobile/-/commit/b085e13898edddf31b6da8c8fc4119bb2cb59c38.patch";
+      hash = "sha256-S3S1FORPC8czFx0ivLVOUhamStaJsKd6oXnh1jbdr3Y=";
+    })
+  ];
+
   nativeBuildInputs = [
     gtk-doc
     meson
