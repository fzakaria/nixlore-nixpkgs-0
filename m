From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] csound: cherry-pick patch to fix build
Date: Thu, 18 Dec 2025 07:13:19 +0000
Message-ID: <471911.patch.96a25d754985@nixpkgs.nixlore.dev>
In-Reply-To: <471911@nixpkgs.nixlore.dev>
References: <471911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471911/commits/96a25d7549851fa07abe845010cf0cea9d3d8c0c
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How did this build before? I do not know.
---
 pkgs/by-name/cs/csound/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/cs/csound/package.nix b/pkgs/by-name/cs/csound/package.nix
index 155fddc1ca92..95d836daba40 100644
--- a/pkgs/by-name/cs/csound/package.nix
+++ b/pkgs/by-name/cs/csound/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   libsndfile,
   libsamplerate,
@@ -36,6 +37,14 @@ stdenv.mkDerivation {
     sha256 = "sha256-NDYltwmjBsX1DWCjy8/4cXMSl3/mK+HaQHSKUmRR9TI=";
   };
 
+  patches = [
+    # Fix typo that breaks build
+    (fetchpatch {
+      url = "https://github.com/csound/csound/commit/bb9bafcfa17a87d3733eda1e25a812fd0be08ac6.diff";
+      hash = "sha256-0M047uALPAoyQP0LbfBAybb2DWQ2/6QwZXxUjs1O1fE=";
+    })
+  ];
+
   cmakeFlags = [
     "-DBUILD_CSOUND_AC=0"
   ] # fails to find Score.hpp
