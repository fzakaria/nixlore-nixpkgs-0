From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.puae2021: 0-unstable-2025-11-02 -> 0-unstable-2026-11-09
Date: Thu, 12 Nov 2026 11:23:20 +0000
Message-ID: <587141.patch.47880bd62e65@nixpkgs.nixlore.dev>
In-Reply-To: <587141@nixpkgs.nixlore.dev>
References: <587141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587141/commits/47880bd62e654843a49855d5af9fe51a357230ed
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

puae2021 is built from the 2.6.1 branch of libretro-uae, while the
default branch builds the puae core. Make the updateScript follow
the 2.6.1 branch, as the default one picked up master, which does
not produce puae2021_libretro.so.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/li/libretroPackages/cores/puae2021.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/puae2021.nix b/pkgs/by-name/li/libretroPackages/cores/puae2021.nix
index 29e6673f5dd5..659752d7004c 100644
--- a/pkgs/by-name/li/libretroPackages/cores/puae2021.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/puae2021.nix
@@ -2,20 +2,27 @@
   lib,
   fetchFromGitHub,
   mkLibretroCore,
+  unstableGitUpdater,
 }:
 mkLibretroCore {
   core = "puae2021";
-  version = "0-unstable-2025-11-02";
+  version = "0-unstable-2026-11-09";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "libretro-uae";
-    rev = "58527ce9e8cc5f19faae9e6010d2f06fc70b10de";
-    hash = "sha256-wHzjpTh/zuV5KXaMsv7A/7xqYfzLgIUusjwg8LOUzMY=";
+    rev = "5dbac2bf90b2dddf9d3f8d5b2ccad0651f798c1d";
+    hash = "sha256-muHm7OHglvmMyNgGs0Y79P3bq1msqD3FlJjrHZNZ/aw=";
   };
 
   makefile = "Makefile";
 
+  # puae2021 is built from the 2.6.1 branch; master builds the puae core
+  passthru.updateScript = unstableGitUpdater {
+    branch = "2.6.1";
+    hardcodeZeroVersion = true;
+  };
+
   meta = {
     description = "Amiga emulator based on WinUAE (Version 2021)";
     homepage = "https://github.com/libretro/libretro-uae";
