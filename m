From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocmPackages.hiprt: fix build failure
Date: Mon, 19 Oct 2026 16:23:44 +0000
Message-ID: <576039.patch.caab10afaa89@nixpkgs.nixlore.dev>
In-Reply-To: <576039@nixpkgs.nixlore.dev>
References: <576039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576039/commits/caab10afaa89d68316ab2aa30f2a0bd8b073ae09
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recent change somewhere on staging changed the way cmake invokes
a command. Instead of calling a .sh file passed to a command cmake fails
silently instead? In this case hiprt never calls bakeKernel.sh which
means it never creates hiprt/cache/Kernels.h (and other files). Add
bash to the command to fix the build.
---
 pkgs/development/rocm-modules/hiprt/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/rocm-modules/hiprt/default.nix b/pkgs/development/rocm-modules/hiprt/default.nix
index bd2a9f6f11fd..f3d0d9b64abd 100644
--- a/pkgs/development/rocm-modules/hiprt/default.nix
+++ b/pkgs/development/rocm-modules/hiprt/default.nix
@@ -21,6 +21,10 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     substituteInPlace contrib/Orochi/contrib/hipew/src/hipew.cpp --replace-fail '"/opt/rocm/hip/lib/' '"${clr}/lib'
     substituteInPlace hiprt/hiprt_libpath.h --replace-fail '"/opt/rocm/hip/lib/' '"${clr}/lib/'
+    substituteInPlace CMakeLists.txt \
+      --replace-fail \
+        'COMMAND ''${CMAKE_CURRENT_SOURCE_DIR}/tools/bakeKernel.sh' \
+        'COMMAND bash ''${CMAKE_CURRENT_SOURCE_DIR}/tools/bakeKernel.sh'
   '';
 
   nativeBuildInputs = [
