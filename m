From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cpuinfo: enable strictDeps, __structuredAttrs, modernize
Date: Mon, 30 Nov 2026 06:36:34 +0000
Message-ID: <595411.patch.82f353288925@nixpkgs.nixlore.dev>
In-Reply-To: <595411@nixpkgs.nixlore.dev>
References: <595411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595411/commits/82f353288925935bbdb7e6b82f5fd2be909b5bd1
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No change in CA hash of the output (when cherry-picked onto master).

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/cp/cpuinfo/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cp/cpuinfo/package.nix b/pkgs/by-name/cp/cpuinfo/package.nix
index 8f8c716aa020..033b986c76bb 100644
--- a/pkgs/by-name/cp/cpuinfo/package.nix
+++ b/pkgs/by-name/cp/cpuinfo/package.nix
@@ -21,7 +21,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
 
-  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+  passthru.tests = {
+    pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+    cmake-config = testers.hasCmakeConfigModules { package = finalAttrs.finalPackage; };
+  };
 
   nativeBuildInputs = [
     cmake
@@ -43,12 +46,16 @@ stdenv.mkDerivation (finalAttrs: {
   # Instead, allow building in any environment.
   doCheck = false;
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   meta = {
     description = "Tools and library to detect essential for performance optimization information about host CPU";
     homepage = "https://github.com/pytorch/cpuinfo";
     license = lib.licenses.bsd2;
     mainProgram = "cpu-info";
     maintainers = with lib.maintainers; [ pawelchcki ];
+    cmakeConfigModules = [ "cpuinfo" ];
     pkgConfigModules = [ "libcpuinfo" ];
     # https://github.com/pytorch/cpuinfo/blob/ea6b9f1bb6e1001d8b21574d5bc78ddef62e499d/CMakeLists.txt#L98
     platforms = lib.platforms.x86 ++ lib.platforms.aarch ++ lib.platforms.riscv;
