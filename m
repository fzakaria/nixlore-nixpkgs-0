From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpupad: fix with gcc15
Date: Sat, 03 Jan 2026 14:28:58 +0000
Message-ID: <476608.patch.1d850a6b21cc@nixpkgs.nixlore.dev>
In-Reply-To: <476608@nixpkgs.nixlore.dev>
References: <476608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476608/commits/1d850a6b21ccf2cbd391eae647cde4c8e354c09d
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpupad/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/gp/gpupad/package.nix b/pkgs/by-name/gp/gpupad/package.nix
index 25c740910bf0..69ec7e4756b7 100644
--- a/pkgs/by-name/gp/gpupad/package.nix
+++ b/pkgs/by-name/gp/gpupad/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
 
   glslang,
@@ -29,6 +30,12 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     # the current version of glslang no longer separates its libs into sublibs
     ./glslang-use-combined-lib.patch
+
+    (fetchpatch {
+      name = "add-missing-inline.patch";
+      url = "https://github.com/houmain/gpupad/commit/52fcb3619e5e2698a8c11a97668670a5cd0531a8.patch";
+      hash = "sha256-FnC5uKickZVPVr+y1Thvtk+Xi38V0AHBYGU+x64EXrA=";
+    })
   ];
 
   strictDeps = true;
