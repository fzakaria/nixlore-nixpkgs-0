From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openmvs: cite the merged upstream fix for the CUDA error patch
Date: Tue, 03 Nov 2026 23:07:54 +0000
Message-ID: <582875.patch.7d8ac5c6e18c@nixpkgs.nixlore.dev>
In-Reply-To: <582875@nixpkgs.nixlore.dev>
References: <582875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582875/commits/7d8ac5c6e18c8deb2e1302b9165829209709bd4f
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The vendored patch cited cdcseacave/openMVS#1316, which was closed in
favour of #1324. #1324 fixes the uninitialized error strings as part of a
larger rework (e0ef7ee96f) that does not apply to 2.4.0, so the patch
stays until the next release.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/op/openmvs/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openmvs/package.nix b/pkgs/by-name/op/openmvs/package.nix
index 505b1ba1bda1..c8e524c02154 100644
--- a/pkgs/by-name/op/openmvs/package.nix
+++ b/pkgs/by-name/op/openmvs/package.nix
@@ -48,8 +48,10 @@ effectiveStdenv.mkDerivation (finalAttrs: {
 
   patches = [
     # Without a GPU, logging a CUDA error dereferences uninitialized strings and crashes instead of
-    # falling back to the CPU.
-    # https://github.com/cdcseacave/openMVS/pull/1316
+    # falling back to the CPU. Fixed upstream after 2.4.0 by
+    # https://github.com/cdcseacave/openMVS/commit/e0ef7ee96f3b4e69a265adf48a2a94db8ce47c2b
+    # (https://github.com/cdcseacave/openMVS/pull/1324), which does not apply to 2.4.0.
+    # Remove on the next release.
     ./report-cuda-error-uninit.patch
   ];
 
