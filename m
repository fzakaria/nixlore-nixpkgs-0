From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libretro.same_cdi: 0-unstable-2026-03-31 -> 0-unstable-2026-09-26
Date: Thu, 12 Nov 2026 15:09:38 +0000
Message-ID: <587230.patch.826b8d231ffa@nixpkgs.nixlore.dev>
In-Reply-To: <587230@nixpkgs.nixlore.dev>
References: <587230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587230/commits/826b8d231ffaff80bfb48d566c6b722bed60083e
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream replaced the GENie build with a static Makefile.common and
dropped the sources the core does not use, including sol2. Drop the
patch from the unmerged PR #19 and both postPatch fixes, which no
longer apply or are already upstream (<cstdint> in osdlib.h and
corestr.cpp), as well as python3, which the build no longer runs.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../li/libretroPackages/cores/same_cdi.nix    | 27 +++----------------
 1 file changed, 3 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/same_cdi.nix b/pkgs/by-name/li/libretroPackages/cores/same_cdi.nix
index d8527523a885..acd66b915d8b 100644
--- a/pkgs/by-name/li/libretroPackages/cores/same_cdi.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/same_cdi.nix
@@ -2,44 +2,23 @@
   lib,
   alsa-lib,
   fetchFromGitHub,
-  fetchpatch2,
   libGL,
   libGLU,
   mkLibretroCore,
   portaudio,
-  python3,
   libx11,
 }:
 mkLibretroCore {
   core = "same_cdi";
-  version = "0-unstable-2026-03-31";
+  version = "0-unstable-2026-09-26";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "same_cdi";
-    rev = "2184aa6d87a31fb6c64534b9b7b2d26e36bae757";
-    hash = "sha256-8QJtAyVF6KQmWSzQ6t5s4qmSVT8CmRx5uulq4c3LDRo=";
+    rev = "ff9bb99a50d518aef6d2add1c49b7c44447e3e78";
+    hash = "sha256-njOlXPMmfI408B5/aFKwg8Z9+FJvScxhnWOauvMnZao=";
   };
 
-  patches = [
-    (fetchpatch2 {
-      # https://github.com/libretro/same_cdi/pull/19
-      name = "Fixes_compilation_errors_as_per_issue_9.patch";
-      url = "https://github.com/libretro/same_cdi/commit/bf3212315546cdd514118a4f3ea764fd9c401091.patch?full_index=1";
-      hash = "sha256-1vrMxnRtEWUt+6I/4PSfCPDIUAGKkXFd2UVr9473ngo=";
-    })
-  ];
-
-  postPatch = ''
-    # Fix sol2 compatibility with GCC 15 (construct -> emplace)
-    # https://github.com/ThePhD/sol2/issues/1657
-    sed -i 's/this->construct(std::forward<Args>(args)\.\.\.);/this->emplace(std::forward<Args>(args)...);/g' 3rdparty/sol2/sol/sol.hpp
-
-    # Fix missing cstdint include for uint8_t
-    sed -i '1i #include <cstdint>' src/lib/util/corestr.cpp
-  '';
-
-  extraNativeBuildInputs = [ python3 ];
   extraBuildInputs = [
     alsa-lib
     libGL
