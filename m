From: "Joseph Fox-Rabinovitz" <joseph.fox-rabinovitz@saronic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] therion: fix build with fmt 12
Date: Sat, 29 Aug 2026 05:31:03 +0000
Message-ID: <557609.patch.6a5b48844ecc@nixpkgs.nixlore.dev>
In-Reply-To: <557609@nixpkgs.nixlore.dev>
References: <557609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557609/commits/6a5b48844ecc44603d39980f28068630097a4358
X-GitHub-Login: joe-saronic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/therion/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/th/therion/package.nix b/pkgs/by-name/th/therion/package.nix
index 78b07ebca560..faf52cee7cf6 100644
--- a/pkgs/by-name/th/therion/package.nix
+++ b/pkgs/by-name/th/therion/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   pkg-config,
   perl,
@@ -39,6 +40,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-TiyoNYk+wWXyNytQwr5EfRSWzNc42LX3qjMV9M+dsx0=";
   };
 
+  patches = [
+    # fmt >= 12 no longer provides fmt::format via fmt/core.h
+    (fetchpatch {
+      url = "https://github.com/therion/therion/commit/6c7e3a8e82228db0f2c450b7a26c848809d24010.patch";
+      hash = "sha256-sSki7QPDWmmTd3nb97vhuxFm92nfphTrGJM4oJlX39E=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     pkg-config
