From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mprime: add pre phase and post phase hooks
Date: Sat, 02 Aug 2025 16:30:08 +0000
Message-ID: <430411.patch.fd2acaeefa0e@nixpkgs.nixlore.dev>
In-Reply-To: <430411@nixpkgs.nixlore.dev>
References: <430411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430411/commits/fd2acaeefa0eb43dd7aa4f24c2d0839f0da55505
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mprime/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/mp/mprime/package.nix b/pkgs/by-name/mp/mprime/package.nix
index 6e987b4157b4..e3ac811c35e9 100644
--- a/pkgs/by-name/mp/mprime/package.nix
+++ b/pkgs/by-name/mp/mprime/package.nix
@@ -81,14 +81,18 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   buildPhase = ''
+    runHook preBuild
     make -C gwnum -f ${gwnum} ''${enableParallelBuilding:+-j$NIX_BUILD_CORES}
     make -C ${srcDir} ''${enableParallelBuilding:+-j$NIX_BUILD_CORES}
+    runHook postBuild
   '';
 
   installPhase = ''
+    runHook preInstall
     install -Dm555 -t $out/bin ${srcDir}/mprime
 
     install -Dm444 -t $out/${docDir} license.txt readme.txt stress.txt undoc.txt
+    runHook postInstall
   '';
 
   meta = {
