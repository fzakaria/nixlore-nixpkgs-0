From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cudaPackages.buildRedist: patch pkg-config files in lib/pkgconfig
Date: Mon, 12 Oct 2026 04:46:53 +0000
Message-ID: <573071.patch.1bb0f3c5bce1@nixpkgs.nixlore.dev>
In-Reply-To: <573071@nixpkgs.nixlore.dev>
References: <573071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573071/commits/1bb0f3c5bce101d77cff0b6fa25b1dfcd4fdd2c7
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some redistributables, such as NVPL, ship their pkg-config files in
lib/pkgconfig rather than a top-level pkg-config or pkgconfig directory.
Those were never moved to share/pkgconfig and so were never patched,
leaving libdir pointing at /usr/lib. Move lib/pkgconfig as well, and
rewrite a prefix of /usr to the dev output.

Assisted-by: Claude Code (Claude Opus 5.5, claude-opus-5-5)
---
 .../development/cuda-modules/buildRedist/buildRedistHook.bash | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/cuda-modules/buildRedist/buildRedistHook.bash b/pkgs/development/cuda-modules/buildRedist/buildRedistHook.bash
index b4ff85f0a4c0..43b1549498e0 100644
--- a/pkgs/development/cuda-modules/buildRedist/buildRedistHook.bash
+++ b/pkgs/development/cuda-modules/buildRedist/buildRedistHook.bash
@@ -69,7 +69,8 @@ unpackCudaPkgConfigDirs() {
   local path
   local -r pkgConfigDir="${NIX_BUILD_TOP:?}/${sourceRoot:?}/share/pkgconfig"
 
-  for path in "${NIX_BUILD_TOP:?}/${sourceRoot:?}"/{pkg-config,pkgconfig}; do
+  # NOTE: Some redistributables (e.g., NVPL) ship their pkg-config files in lib/pkgconfig.
+  for path in "${NIX_BUILD_TOP:?}/${sourceRoot:?}"/{pkg-config,pkgconfig,lib/pkgconfig}; do
     [[ -d $path ]] || continue
     mkdir -p "$pkgConfigDir"
     mv \
@@ -93,6 +94,7 @@ patchCudaPkgConfig() {
     nixLog "patching $pc"
     sed -i \
       -e "s|^cudaroot\s*=.*\$|cudaroot=${!outputDev:?}|" \
+      -e "s|^prefix\s*=\s*/usr\$|prefix=${!outputDev:?}|" \
       -e "s|^libdir\s*=.*/lib\$|libdir=${!outputLib:?}/lib|" \
       -e "s|^includedir\s*=.*/include\$|includedir=${!outputInclude:?}/include|" \
       "$pc"
