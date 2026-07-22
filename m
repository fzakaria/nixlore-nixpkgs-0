From: "Gerhard Schwanzer" <geri@sdf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsolv: 0.7.37 -> 0.7.39
Date: Wed, 22 Jul 2026 21:12:54 +0000
Message-ID: <544685.patch.5bf2c70fc72b@nixpkgs.nixlore.dev>
In-Reply-To: <544685@nixpkgs.nixlore.dev>
References: <544685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544685/commits/5bf2c70fc72bf8c30d4a87b9ac7233ce76969846
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/openSUSE/libsolv/blob/0.7.39/NEWS
Diff: https://github.com/openSUSE/libsolv/compare/0.7.37...0.7.39

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)
(cherry picked from commit a0bf208c7423c2e5e8a332c609879c2ea59cc889)
---
 pkgs/by-name/li/libsolv/package.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/li/libsolv/package.nix b/pkgs/by-name/li/libsolv/package.nix
index 63a1ac4e31d6..4e7ff8c5fc0b 100644
--- a/pkgs/by-name/li/libsolv/package.nix
+++ b/pkgs/by-name/li/libsolv/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   ninja,
   pkg-config,
@@ -19,24 +18,16 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "0.7.37";
+  version = "0.7.39";
   pname = "libsolv";
 
   src = fetchFromGitHub {
     owner = "openSUSE";
     repo = "libsolv";
     rev = finalAttrs.version;
-    hash = "sha256-hiumMnTJ3eP+acH2V0eNTM71Fw//IWQPechCA0+kH1s=";
+    hash = "sha256-nl1g1BKauSXV54xjO/1jDQMbr1WfycupR0CPqkgkzrA=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "CVE-2026-9149";
-      url = "https://github.com/openSUSE/libsolv/commit/210386037c892a720972ad35a3d8f7073b4d763b.patch";
-      hash = "sha256-ju3xn78UGMR5usq1e1ovFTWnKW1TPDA77sNGx8yc8Z8=";
-    })
-  ];
-
   cmakeFlags = [
     "-DENABLE_COMPLEX_DEPS=true"
     (lib.cmakeBool "ENABLE_CONDA" withConda)
