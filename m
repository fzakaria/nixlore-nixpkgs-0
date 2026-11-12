From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libretro.blastem: 0-unstable-2022-07-26 -> 0-unstable-2026-11-08
Date: Thu, 12 Nov 2026 13:28:01 +0000
Message-ID: <587198.patch.c635bba654f7@nixpkgs.nixlore.dev>
In-Reply-To: <587198@nixpkgs.nixlore.dev>
References: <587198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587198/commits/c635bba654f7abe8d6034a88abbbcb4a37eaf49f
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build now generates CPU cores with cpu_dsl.py, so add python3.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/li/libretroPackages/cores/blastem.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/blastem.nix b/pkgs/by-name/li/libretroPackages/cores/blastem.nix
index cdcba56c6a98..9aa1fb578a7d 100644
--- a/pkgs/by-name/li/libretroPackages/cores/blastem.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/blastem.nix
@@ -2,18 +2,22 @@
   lib,
   fetchFromGitHub,
   mkLibretroCore,
+  python3,
 }:
 mkLibretroCore {
   core = "blastem";
-  version = "0-unstable-2022-07-26";
+  version = "0-unstable-2026-11-08";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "blastem";
-    rev = "277e4a62668597d4f59cadda1cbafb844f981d45";
-    hash = "sha256-EHvKElPw8V5Z6LnMaQXBCdM4niLIlF3aBm8dRbeYXHs=";
+    rev = "ec73825ece2a134beb7825a5fd6fd21a398ff12e";
+    hash = "sha256-/tKLDecaH7uXybLRHFThmOKG/XL4oTqDGVQl3DiWAKs=";
   };
 
+  # cpu_dsl.py generates the CPU cores at build time
+  extraNativeBuildInputs = [ python3 ];
+
   meta = {
     description = "Port of BlastEm to libretro";
     homepage = "https://github.com/libretro/blastem";
