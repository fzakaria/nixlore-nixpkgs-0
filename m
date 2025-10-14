From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] gpa: fix build with gpgme 2.0
Date: Tue, 14 Oct 2025 08:17:00 +0000
Message-ID: <451898.patch.0aac596502af@nixpkgs.nixlore.dev>
In-Reply-To: <451898@nixpkgs.nixlore.dev>
References: <451898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451898/commits/0aac596502af9edd4719b2f53a148ad662780264
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpa/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/gp/gpa/package.nix b/pkgs/by-name/gp/gpa/package.nix
index 349d37ba3ac7..29ec915516d2 100644
--- a/pkgs/by-name/gp/gpa/package.nix
+++ b/pkgs/by-name/gp/gpa/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch,
   intltool,
   pkg-config,
   gtk3,
@@ -19,6 +20,14 @@ stdenv.mkDerivation rec {
     hash = "sha256-Jqj6W/cFQct0Hwxxt8/ikbHqVuq2jusHqpYs71zfM8w=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "remove-trust_item-stuff-to-make-it-build-with-gpgme-2.x.patch";
+      url = "https://dev.gnupg.org/rGPAb6ba8bcc6db7765667cd6c49b7edc9a2073bc74f?diff=1";
+      hash = "sha256-A3Cx4zub3Um09yjZ1mu0PZe/v7rmhXjND0Hg5WkcIf8=";
+    })
+  ];
+
   nativeBuildInputs = [
     intltool
     pkg-config
