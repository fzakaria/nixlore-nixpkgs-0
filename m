From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cudaPackages.cutlass: ignore pre-release tags in updateScript
Date: Sun, 25 Oct 2026 02:02:30 +0000
Message-ID: <578598.patch.9d99a993a150@nixpkgs.nixlore.dev>
In-Reply-To: <578598@nixpkgs.nixlore.dev>
References: <578598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578598/commits/9d99a993a150e872237688293c59faa57657d986
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CUTLASS tags pre-releases such as v4.8.0dev, which gitUpdater picked as
the newest version (https://github.com/NixOS/nixpkgs/pull/560392).

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/development/cuda-modules/packages/cutlass.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/cuda-modules/packages/cutlass.nix b/pkgs/development/cuda-modules/packages/cutlass.nix
index a1be909232d3..e1e8d4ee7c08 100644
--- a/pkgs/development/cuda-modules/packages/cutlass.nix
+++ b/pkgs/development/cuda-modules/packages/cutlass.nix
@@ -203,6 +203,8 @@ backendStdenv.mkDerivation (finalAttrs: {
     updateScript = gitUpdater {
       inherit (finalAttrs) pname version;
       rev-prefix = "v";
+      # Skip pre-releases, such as v4.8.0dev
+      ignoredVersions = "dev|rc";
     };
     # TODO:
     # tests.test = cutlass.overrideAttrs { doCheck = true; };
