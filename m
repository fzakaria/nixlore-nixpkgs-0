From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] armips: fix build (GCC 15 compatibility)
Date: Sun, 01 Feb 2026 07:41:14 +0000
Message-ID: <485860.patch.f0e7bd2e9c46@nixpkgs.nixlore.dev>
In-Reply-To: <485860@nixpkgs.nixlore.dev>
References: <485860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485860/commits/f0e7bd2e9c46de629383f982c3136b2d0d7534e1
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tracking: https://github.com/NixOS/nixpkgs/issues/475479
---
 pkgs/by-name/ar/armips/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ar/armips/package.nix b/pkgs/by-name/ar/armips/package.nix
index b12b033db896..c9a883d0b2a5 100644
--- a/pkgs/by-name/ar/armips/package.nix
+++ b/pkgs/by-name/ar/armips/package.nix
@@ -28,6 +28,10 @@ clangStdenv.mkDerivation (finalAttrs: {
         "cmake_minimum_required(VERSION 3.13)"
   '';
 
+  # Fix GCC 15 compatibility
+  # error: unknown type name 'uint32_t'
+  env.CXXFLAGS = "-include cstdint";
+
   nativeBuildInputs = [ cmake ];
 
   installPhase = ''
