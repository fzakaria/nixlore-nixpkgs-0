From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] snes9x: apply patch for CVE-2026-39199
Date: Wed, 21 Oct 2026 09:15:23 +0000
Message-ID: <576749.patch.536b8bd92b4e@nixpkgs.nixlore.dev>
In-Reply-To: <576749@nixpkgs.nixlore.dev>
References: <576749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576749/commits/536b8bd92b4e22d1016e130c3766cc6f1ed14f75
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport upstream commit 96b366100172723f6314c40e237b370f4f7b59f4,
which fixes an out-of-bounds write when applying a crafted UPS patch.

Fixes #532926

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit a6f34d79884a608ccd06a2d4c7cbecf56a5f2bc5)
---
 pkgs/by-name/sn/snes9x/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/sn/snes9x/package.nix b/pkgs/by-name/sn/snes9x/package.nix
index 76eca8ac9e59..58190714dc9b 100644
--- a/pkgs/by-name/sn/snes9x/package.nix
+++ b/pkgs/by-name/sn/snes9x/package.nix
@@ -4,6 +4,7 @@
   alsa-lib,
   cmake,
   fetchFromGitHub,
+  fetchpatch,
   gtkmm3,
   libGLX,
   libx11,
@@ -44,6 +45,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     ./glslang-include-cstdint.patch
+    (fetchpatch {
+      name = "CVE-2026-39199.patch";
+      url = "https://github.com/snes9xgit/snes9x/commit/96b366100172723f6314c40e237b370f4f7b59f4.patch";
+      hash = "sha256-oYj0vqAeChlXNnuQOAmrg7x9SU0qH18r7+1wLe981oc=";
+    })
   ];
 
   nativeBuildInputs = [
