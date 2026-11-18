From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/23] cudaPackages.cuco: fix updateScript to keep the zero version
Date: Wed, 18 Nov 2026 18:19:09 +0000
Message-ID: <590018.patch.f7a5d684e525@nixpkgs.nixlore.dev>
In-Reply-To: <590018@nixpkgs.nixlore.dev>
References: <590018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590018/commits/f7a5d684e5256ba54bff97398e00b810a5fbc151
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version is 0-unstable-DATE, but unstableGitUpdater uses the nearest git tag as the version prefix and fails unless it starts with a digit, so the bot stops with "Last tag 'pair-atomic' does not start with a digit". Pass hardcodeZeroVersion = true to keep the 0-unstable-DATE format. No derivation change.

Assisted-by: Claude Code
---
 pkgs/development/cuda-modules/packages/cuco.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/cuda-modules/packages/cuco.nix b/pkgs/development/cuda-modules/packages/cuco.nix
index 78e98661143e..ceeaf307a7e2 100644
--- a/pkgs/development/cuda-modules/packages/cuco.nix
+++ b/pkgs/development/cuda-modules/packages/cuco.nix
@@ -79,7 +79,10 @@ backendStdenv.mkDerivation (finalAttrs: {
       enableParallelChecking = false; # 500+ tests
     };
 
-    updateScript = unstableGitUpdater { branch = "dev"; };
+    updateScript = unstableGitUpdater {
+      hardcodeZeroVersion = true;
+      branch = "dev";
+    };
     platformAssertions = [
       {
         message = "cuCollections requires CCCL 3.4.3, first shipped with CUDA 13.4 (found ${cudaMajorMinorVersion})";
