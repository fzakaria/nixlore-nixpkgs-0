From: "Gerhard Schwanzer" <geri@sdf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proftpd: 1.3.9a -> 1.3.9c
Date: Thu, 23 Jul 2026 20:31:56 +0000
Message-ID: <545015.patch.51d52633a3bc@nixpkgs.nixlore.dev>
In-Reply-To: <545015@nixpkgs.nixlore.dev>
References: <545015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545015/commits/51d52633a3bc0c0f3a024b67812815e03e9b6d74
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)
(cherry picked from commit cb0d4be6a7068a5a5472d4e37124eea7e7a60e5a)
---
 pkgs/by-name/pr/proftpd/package.nix | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/pr/proftpd/package.nix b/pkgs/by-name/pr/proftpd/package.nix
index 1a3af64bb3de..23584a9f4beb 100644
--- a/pkgs/by-name/pr/proftpd/package.nix
+++ b/pkgs/by-name/pr/proftpd/package.nix
@@ -1,7 +1,6 @@
 {
   stdenv,
   lib,
-  fetchpatch,
   fetchFromGitHub,
   libcap,
   libsodium,
@@ -20,23 +19,16 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "proftpd";
-  version = "1.3.9a";
+  version = "1.3.9c";
 
   src = fetchFromGitHub {
     owner = "proftpd";
     repo = "proftpd";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SNLzIwMF6XU2SAc5B9LIW2Jeh1Fa4CVumQYd2O0XxRY=";
+    hash = "sha256-3Wy5Xm9vynYWmNhoFYtYXCVfAaAMU4kB/ZaRNyRwiQQ=";
   };
 
-  patches = [
-    ./no-install-user.patch
-    (fetchpatch {
-      name = "CVE-2026-44331.patch";
-      url = "https://github.com/proftpd/proftpd/commit/5e06acc4687046c7bf794b55bd8c44a86a05ae61.patch";
-      hash = "sha256-1YM9yeiZJwU2CasPhf4g9O8Jf/B01ullFeUkERFe9WY=";
-    })
-  ];
+  patches = [ ./no-install-user.patch ];
 
   strictDeps = true;
   enableParallelBuilding = true;
