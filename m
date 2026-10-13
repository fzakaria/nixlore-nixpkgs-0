From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.libnvshmem: fix build by fixing output name
Date: Tue, 13 Oct 2026 19:32:53 +0000
Message-ID: <573732.patch.f0a26468aeaf@nixpkgs.nixlore.dev>
In-Reply-To: <573732@nixpkgs.nixlore.dev>
References: <573732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573732/commits/f0a26468aeaf8ed6dc9b9fbca3f3b846d0ab7d42
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/cuda-modules/packages/libnvshmem.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/cuda-modules/packages/libnvshmem.nix b/pkgs/development/cuda-modules/packages/libnvshmem.nix
index a20f6836ac91..4457c997990e 100644
--- a/pkgs/development/cuda-modules/packages/libnvshmem.nix
+++ b/pkgs/development/cuda-modules/packages/libnvshmem.nix
@@ -203,7 +203,7 @@ backendStdenv.mkDerivation (finalAttrs: {
     mv -v "$out"/{changelog,git_commit.txt,License.txt,version.txt} "$out/share/"
 
     moveToOutput "bin/examples" "$samples"
-    moveToOutput "bin/perftest" "$tests"
+    moveToOutput "bin/perftest" "$test"
   '';
 
   # These are all dlopen'd by bare soname, so buildInputs alone never reaches a RUNPATH. The contrast
