From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] persistent-cache-cpp: Fix build with Boost 1.89
Date: Mon, 23 Feb 2026 21:51:46 +0000
Message-ID: <493457.patch.f8fae2858a17@nixpkgs.nixlore.dev>
In-Reply-To: <493457@nixpkgs.nixlore.dev>
References: <493457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493457/commits/f8fae2858a17d1245c3f8c97020336bb8f101540
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/persistent-cache-cpp/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/pe/persistent-cache-cpp/package.nix b/pkgs/by-name/pe/persistent-cache-cpp/package.nix
index 0db45ec2837d..e3651b102035 100644
--- a/pkgs/by-name/pe/persistent-cache-cpp/package.nix
+++ b/pkgs/by-name/pe/persistent-cache-cpp/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitLab,
+  fetchpatch,
   gitUpdater,
   testers,
   boost,
@@ -32,6 +33,15 @@ stdenv.mkDerivation (finalAttrs: {
     "doc"
   ];
 
+  patches = [
+    # Remove when version > 1.0.9
+    (fetchpatch {
+      name = "0001-persistent-cache-cpp-Fix-compatibility-with-Boost-1.89.patch";
+      url = "https://gitlab.com/ubports/development/core/lib-cpp/persistent-cache-cpp/-/commit/121397b58bdb2d6750a41bec0cf1676e4e9b8cf5.patch";
+      hash = "sha256-QKPf5E49NNZ+rzCCknJNQjcd/bEgHuh23RBM892Xz1o=";
+    })
+  ];
+
   postPatch = ''
     # Wrong concatenation
     substituteInPlace data/libpersistent-cache-cpp.pc.in \
