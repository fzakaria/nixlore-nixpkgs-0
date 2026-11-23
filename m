From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hamlib_4: fix build with swig 4.5
Date: Mon, 23 Nov 2026 09:09:23 +0000
Message-ID: <592032.patch.201f3bbebf3e@nixpkgs.nixlore.dev>
In-Reply-To: <592032@nixpkgs.nixlore.dev>
References: <592032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592032/commits/201f3bbebf3e8262f7359781f03a2266c63c2ad4
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hamlib_4/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ha/hamlib_4/package.nix b/pkgs/by-name/ha/hamlib_4/package.nix
index f4077f5bcd80..c63f0a15bfa7 100644
--- a/pkgs/by-name/ha/hamlib_4/package.nix
+++ b/pkgs/by-name/ha/hamlib_4/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   perl,
   swig,
   autoreconfHook,
@@ -33,6 +34,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-t1GgCYH+AJE5UZKQu+9uqx7fJDv4zuT0OzWxicZFfdQ=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "fix-python-bindings-swig-4.5.patch";
+      url = "https://github.com/Hamlib/Hamlib/commit/251815bbe505b51677ad3828cff9f071988e473c.patch";
+      hash = "sha256-9P9h4pgxNxC1wkOv4d+QeZaNCZTkAL9HOrRwhOrISkA=";
+    })
+  ];
+
   strictDeps = true;
   depsBuildBuild = [ buildPackages.stdenv.cc ];
   nativeBuildInputs = [
