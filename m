From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] rapids-cmake: accept newer CCCL releases
Date: Wed, 04 Nov 2026 17:06:56 +0000
Message-ID: <583239.patch.d77cbbd7149d@nixpkgs.nixlore.dev>
In-Reply-To: <583239@nixpkgs.nixlore.dev>
References: <583239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583239/commits/d77cbbd7149d565a5428454d1ca2fd2d3a11e474
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rapids_cpm_cccl looks for exactly the CCCL release in versions.json
(find_package(CCCL 3.4.3 EXACT) for 26.08), which only CUDA 13.4 ships.
With CUDA 13.5 (CCCL 3.5.0), cudaPackages.rmm, raft and cuvs failed to
configure, because CPM cannot fetch CCCL 3.4.3 in the sandbox, and
cudaPackages.cuco only configured because it doesn't need the CCCL
targets at build time. CCCL's package version file accepts any newer
release with the same major version, so drop EXACT.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ra/rapids-cmake/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/ra/rapids-cmake/package.nix b/pkgs/by-name/ra/rapids-cmake/package.nix
index fd115bedbe5a..d14e73dba5f3 100644
--- a/pkgs/by-name/ra/rapids-cmake/package.nix
+++ b/pkgs/by-name/ra/rapids-cmake/package.nix
@@ -20,6 +20,16 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-bkdeEr7nXL59WTv5x6EsHENuFft41mC4hD3Ke73NVjA=";
   };
 
+  # rapids_cpm_cccl looks for exactly the CCCL release in versions.json (3.4.3 for 26.08), which CUDA 13.4 ships, so
+  # the RAPIDS libraries fail to configure with a newer CUDA, whose CCCL is newer. CCCL's package version file accepts
+  # any newer release with the same major version, so drop EXACT and accept those.
+  postPatch = ''
+    substituteInPlace rapids-cmake/cpm/cccl.cmake \
+      --replace-fail \
+        "CPM_ARGS FIND_PACKAGE_ARGUMENTS EXACT \''${cpm_find_info}" \
+        "CPM_ARGS \''${cpm_find_info}"
+  '';
+
   dontConfigure = true;
   dontBuild = true;
 
