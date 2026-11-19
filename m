From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] cudaPackages.cuquantum: scope solver problem to affected releases
Date: Thu, 19 Nov 2026 18:17:13 +0000
Message-ID: <590547.patch.b40506bc24a7@nixpkgs.nixlore.dev>
In-Reply-To: <590547@nixpkgs.nixlore.dev>
References: <590547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590547/commits/b40506bc24a73121f0f1932499f61ae5a200a2dd
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/development/cuda-modules/packages/cuquantum.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/cuda-modules/packages/cuquantum.nix b/pkgs/development/cuda-modules/packages/cuquantum.nix
index 3c06384ebae4..436618206b92 100644
--- a/pkgs/development/cuda-modules/packages/cuquantum.nix
+++ b/pkgs/development/cuda-modules/packages/cuquantum.nix
@@ -80,7 +80,10 @@ buildRedist (
       problems =
         lib.optionalAttrs
           (
-            cuquantumAtLeast "26.09"
+            lib.elem (lib.versions.majorMinor finalAttrs.version) [
+              "26.09"
+              "26.11"
+            ]
             && libcusolvermp.meta.available
             && (
               lib.versionOlder libcusolvermp.version "0.9.1" || lib.versionAtLeast libcusolvermp.version "0.10.0"
