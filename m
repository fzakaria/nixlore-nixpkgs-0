From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vapoursynth-znedi3: unstable-2023-07-09 -> 3.3
Date: Tue, 13 Oct 2026 22:29:08 +0000
Message-ID: <573804.patch.06a4601d4d34@nixpkgs.nixlore.dev>
In-Reply-To: <573804@nixpkgs.nixlore.dev>
References: <573804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573804/commits/06a4601d4d340e43cdaf721feda046b2ee82569a
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the build with GCC 16 (graphengine used PTRDIFF_MAX without
including <cstdint>).

Changelog: https://github.com/sekrit-twc/znedi3/releases/tag/r3.3

Assisted-by: claude-opus-5-5
---
 pkgs/by-name/va/vapoursynth-znedi3/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/va/vapoursynth-znedi3/package.nix b/pkgs/by-name/va/vapoursynth-znedi3/package.nix
index 5e3181e5823c..c2beb5c92dfc 100644
--- a/pkgs/by-name/va/vapoursynth-znedi3/package.nix
+++ b/pkgs/by-name/va/vapoursynth-znedi3/package.nix
@@ -5,16 +5,16 @@
   vapoursynth,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "vapoursynth-znedi3";
-  version = "unstable-2023-07-09";
+  version = "3.3";
 
   src = fetchFromGitHub {
     fetchSubmodules = true;
     owner = "sekrit-twc";
     repo = "znedi3";
-    rev = "68dc130bc37615fd912d1dc1068261f00f54b146";
-    hash = "sha256-QC+hMMfp6XwW4PqsN6sip1Y7ttiYn/xuxq/pUg/trog=";
+    tag = "r${finalAttrs.version}";
+    hash = "sha256-47QqqNkN1FuEaOrhhOOPFUGeXh2GJ3Vj35K271CFyoA=";
   };
 
   buildInputs = [ vapoursynth ];
@@ -52,4 +52,4 @@ stdenv.mkDerivation {
     ];
     maintainers = with lib.maintainers; [ snaki ];
   };
-}
+})
