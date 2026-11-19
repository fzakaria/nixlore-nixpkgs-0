From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] torch-tensorrt: require CUDA 13 for 2.15
Date: Thu, 19 Nov 2026 18:17:08 +0000
Message-ID: <590547.patch.455b36c7f77c@nixpkgs.nixlore.dev>
In-Reply-To: <590547@nixpkgs.nixlore.dev>
References: <590547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590547/commits/455b36c7f77cd359f8b963fbb49d17796085cb70
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/to/torch-tensorrt/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/to/torch-tensorrt/package.nix b/pkgs/by-name/to/torch-tensorrt/package.nix
index f523c85cd9cb..79bcdfbb9c58 100644
--- a/pkgs/by-name/to/torch-tensorrt/package.nix
+++ b/pkgs/by-name/to/torch-tensorrt/package.nix
@@ -173,12 +173,16 @@ cudaPackages.backendStdenv.mkDerivation (finalAttrs: {
       lib.optionalAttrs
         (
           !torch.cudaSupport
+          || cudaPackages.cudaMajorVersion != "13"
           || lib.versions.majorMinor torch.version != lib.versions.majorMinor finalAttrs.version
         )
         {
           broken.message =
-            "torch-tensorrt ${finalAttrs.version} needs a CUDA build of torch ${lib.versions.majorMinor finalAttrs.version}.x;"
-            + " got torch ${torch.version}${lib.optionalString (!torch.cudaSupport) " without CUDA"}.";
+            "torch-tensorrt ${finalAttrs.version} requires torch ${lib.versions.majorMinor finalAttrs.version}.x with CUDA 13."
+            + " Found torch ${torch.version}"
+            + (
+              if torch.cudaSupport then " with CUDA ${cudaPackages.cudaMajorMinorVersion}." else " without CUDA."
+            );
         };
     maintainers = with lib.maintainers; [ connorbaker ];
     teams = [ lib.teams.cuda ];
