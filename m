From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 74/93] linux: unpack source tree into the final location
Date: Sun, 11 Oct 2026 14:00:25 +0000
Message-ID: <572819.patch.42f4cc3a70df@nixpkgs.nixlore.dev>
In-Reply-To: <572819@nixpkgs.nixlore.dev>
References: <572819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572819/commits/42f4cc3a70dfee64ba246bcb2be5764414432201
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This saves copying it after the build, and avoids issues relating
to the kernel build system recording the absolute directory of the
source tree and triggering unnecessary rebuilds when it changes.
---
 pkgs/os-specific/linux/kernel/build.nix | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/build.nix b/pkgs/os-specific/linux/kernel/build.nix
index d3d87964e717..9be928f40796 100644
--- a/pkgs/os-specific/linux/kernel/build.nix
+++ b/pkgs/os-specific/linux/kernel/build.nix
@@ -359,6 +359,16 @@ lib.makeOverridable (
     ]
     ++ commonMakeFlags;
 
+    preUnpack = ''
+      mkdir -p "$dev/lib/modules/${modDirVersion}"
+      cd "$dev/lib/modules/${modDirVersion}"
+    '';
+
+    postUnpack = ''
+      mv "$sourceRoot" source
+      sourceRoot=source
+    '';
+
     postPatch = ''
       # Set randstruct seed to a deterministic but diversified value. Note:
       # we could have instead patched gen-random-seed.sh to take input from
@@ -385,8 +395,8 @@ lib.makeOverridable (
     configurePhase = ''
       runHook preConfigure
 
-      mkdir build
-      export buildRoot="$(pwd)/build"
+      export buildRoot="$NIX_BUILD_TOP/build"
+      mkdir -- "$buildRoot"
 
       echo "manual-config configurePhase buildRoot=$buildRoot pwd=$PWD"
 
@@ -424,12 +434,7 @@ lib.makeOverridable (
 
       unlink $modules/lib/modules/${modDirVersion}/build
 
-      mkdir -p $dev/lib/modules/${modDirVersion}/{build,source}
-
-      # To save space, exclude a bunch of unneeded stuff when copying.
-      (cd .. && rsync --archive --prune-empty-dirs \
-          --exclude='/build/' \
-          * $dev/lib/modules/${modDirVersion}/source/)
+      mkdir -p $dev/lib/modules/${modDirVersion}/build
 
       cd $dev/lib/modules/${modDirVersion}/source
 
