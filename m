From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iotop: use makeBinaryWrapper to fix usage in security.wrappers
Date: Fri, 16 Oct 2026 22:20:34 +0000
Message-ID: <575013.patch.65cd637259ea@nixpkgs.nixlore.dev>
In-Reply-To: <575013@nixpkgs.nixlore.dev>
References: <575013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575013/commits/65cd637259ea24a00d08f3d13cc5d4c394ef8b24
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/io/iotop/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/io/iotop/package.nix b/pkgs/by-name/io/iotop/package.nix
index c82d3138064b..e3c81982c868 100644
--- a/pkgs/by-name/io/iotop/package.nix
+++ b/pkgs/by-name/io/iotop/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchurl,
+  makeBinaryWrapper,
   python3Packages,
   fetchpatch,
 }:
@@ -22,6 +23,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
     })
   ];
 
+  # use the binary wrapper to allow usage in security.wrappers via programs.iotop
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
   build-system = [ python3Packages.setuptools ];
 
   doCheck = false;
