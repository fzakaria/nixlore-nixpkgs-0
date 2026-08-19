From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dlib: test python dlib package in passthru
Date: Wed, 19 Aug 2026 16:58:30 +0000
Message-ID: <554373.patch.5111a03c0a0e@nixpkgs.nixlore.dev>
In-Reply-To: <554373@nixpkgs.nixlore.dev>
References: <554373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554373/commits/5111a03c0a0ed67d5d7e1756ff69d18e6e415a78
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dl/dlib/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/dl/dlib/package.nix b/pkgs/by-name/dl/dlib/package.nix
index 09f039d698ec..9372713c7ae0 100644
--- a/pkgs/by-name/dl/dlib/package.nix
+++ b/pkgs/by-name/dl/dlib/package.nix
@@ -17,6 +17,7 @@
   avxSupport ? stdenv.hostPlatform.avxSupport,
   cudaSupport ? config.cudaSupport,
   cudaPackages,
+  python3Packages,
 }@inputs:
 (if cudaSupport then cudaPackages.backendStdenv else inputs.stdenv).mkDerivation rec {
   pname = "dlib";
@@ -81,6 +82,9 @@
   );
 
   passthru = {
+    tests = {
+      python-dlib = python3Packages.dlib;
+    };
     inherit
       cudaSupport
       cudaPackages
