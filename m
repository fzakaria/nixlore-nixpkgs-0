From: "Mrmaxmeier" <Mrmaxmeier@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rr: 5.9.0 -> 5.10.0
Date: Wed, 21 Oct 2026 22:23:34 +0000
Message-ID: <577068.patch.dd29021a5ed2@nixpkgs.nixlore.dev>
In-Reply-To: <577068@nixpkgs.nixlore.dev>
References: <577068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577068/commits/dd29021a5ed2ec788ac4ed83142a08b2c3f09beb
X-GitHub-Login: Mrmaxmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/analysis/rr/default.nix      | 13 ++-----------
 .../tools/analysis/rr/zen_workaround.nix            |  9 ---------
 2 files changed, 2 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/tools/analysis/rr/default.nix b/pkgs/development/tools/analysis/rr/default.nix
index 4a86304b1986..10b80baad9e5 100644
--- a/pkgs/development/tools/analysis/rr/default.nix
+++ b/pkgs/development/tools/analysis/rr/default.nix
@@ -3,7 +3,6 @@
   gccMultiStdenv,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   bash,
   capnproto,
   cmake,
@@ -22,24 +21,16 @@ let
   stdenv' = if stdenv.hostPlatform.isx86_64 then gccMultiStdenv else stdenv;
 in
 stdenv'.mkDerivation (finalAttrs: {
-  version = "5.9.0";
+  version = "5.10.0";
   pname = "rr";
 
   src = fetchFromGitHub {
     owner = "rr-debugger";
     repo = "rr";
     rev = finalAttrs.version;
-    hash = "sha256-o+HXrgGXdsvjlNh70qsXRtp2yXOiZIT30ejfs1KEaqE=";
+    hash = "sha256-57g50US4WUvpPTKOllzfntHvScUmU5m/lbYqn9j80qY=";
   };
 
-  patches = [
-    # fix build w/ glibc-2.42
-    (fetchpatch {
-      url = "https://github.com/rr-debugger/rr/commit/6251648873b9e1ed23536beebbaa5d6fead3d5be.patch";
-      hash = "sha256-k+jeGUJyybYq3GF2zIhpDF8NT66Buq6nztUbh28qVD8=";
-    })
-  ];
-
   postPatch = ''
     substituteInPlace src/Command.cc --replace '_BSD_SOURCE' '_DEFAULT_SOURCE'
     patchShebangs src
diff --git a/pkgs/development/tools/analysis/rr/zen_workaround.nix b/pkgs/development/tools/analysis/rr/zen_workaround.nix
index 91b5036d82f2..23cc0f94c3b6 100644
--- a/pkgs/development/tools/analysis/rr/zen_workaround.nix
+++ b/pkgs/development/tools/analysis/rr/zen_workaround.nix
@@ -1,7 +1,6 @@
 {
   stdenv,
   lib,
-  fetchpatch,
   kernel,
   rr,
 }:
@@ -16,14 +15,6 @@ stdenv.mkDerivation {
 
   inherit (rr) src version;
   sourceRoot = "${rr.src.name}/third-party/zen-pmu-workaround";
-  patches = [
-    (fetchpatch {
-      name = "kernel-6.16.patch";
-      url = "https://github.com/rr-debugger/rr/commit/86aa1ebe03c6a7f60eb65249233f866fd3da8316.diff";
-      stripLen = 2;
-      hash = "sha256-zj5MNwlZmWnagu0tE5Jl5a48wEF0lqNTh4KcbhmOkOo=";
-    })
-  ];
 
   hardeningDisable = [ "pic" ];
   nativeBuildInputs = kernel.moduleBuildDependencies;
