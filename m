From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] blender: build from source repo instead of release tarball
Date: Sat, 07 Nov 2026 04:29:35 +0000
Message-ID: <584269.patch.70f384799194@nixpkgs.nixlore.dev>
In-Reply-To: <584269@nixpkgs.nixlore.dev>
References: <584269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584269/commits/70f3847991948636ebbe74fa66aac1fe318f3175
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Blender release tarball used to be a compilation from multiple repos,
which previously made this challenging, but now everything necessary is
within the main repo. Need to `fetchLFS` since some required files are
stored in LFS. Even though `forceFetchGit` is implicit with `fetchLFS`,
make it explicit anyway since tarball fetchzip will fail due to anti-bot
protection.

A few reasons to do this:

- Makes it easier to change to build against arbitrary upstream commits
- Potentially reduces xz-style supply chain attacks
- It gets us the test files, allowing us to potentially run the Blender
  test suite for validation
---
 pkgs/by-name/bl/blender/package.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
index f14f067a33d7..5a4f706772dc 100644
--- a/pkgs/by-name/bl/blender/package.nix
+++ b/pkgs/by-name/bl/blender/package.nix
@@ -15,8 +15,8 @@
   dbus,
   draco,
   embree,
+  fetchFromGitea,
   fetchFromGitHub,
-  fetchzip,
   ffmpeg_7,
   fftw,
   fftwFloat,
@@ -130,10 +130,14 @@ stdenv'.mkDerivation (finalAttrs: {
   strictDeps = true;
   __structuredAttrs = true;
 
-  src = fetchzip {
-    name = "source";
-    url = "https://download.blender.org/source/blender-${finalAttrs.version}.tar.xz";
-    hash = "sha256-umFiI2GnG54t9LQAKUpC2ZHVeq+oN5xmpOf4H+nql6M=";
+  src = fetchFromGitea {
+    domain = "projects.blender.org";
+    owner = "blender";
+    repo = "blender";
+    tag = "v${finalAttrs.version}";
+    forceFetchGit = true; # tarball downloads are behind anti-bot protection
+    fetchLFS = true;
+    hash = "sha256-auBd3YaQ3NvzsMoI7rDcaI1m6XVT6o9p6heKtAzZnI4=";
   };
 
   patches = [
