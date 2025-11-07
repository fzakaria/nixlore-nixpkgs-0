From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] opencv.tests: add big-parallel to requiredSystemFeatures
Date: Fri, 07 Nov 2025 22:29:58 +0000
Message-ID: <459592.patch.edec19b63d47@nixpkgs.nixlore.dev>
In-Reply-To: <459592@nixpkgs.nixlore.dev>
References: <459592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459592/commits/edec19b63d47cc92913ee6aad7e293535ed8be4f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/opencv/tests.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/opencv/tests.nix b/pkgs/development/libraries/opencv/tests.nix
index 2d0fb46c2861..4499b72aa31e 100644
--- a/pkgs/development/libraries/opencv/tests.nix
+++ b/pkgs/development/libraries/opencv/tests.nix
@@ -83,7 +83,7 @@ runCommand "opencv4-tests"
 
     testRunner = optionalString (!isDarwin) "${getExe xvfb-run} -a ";
 
-    requiredSystemFeatures = optionals cudaSupport [ "cuda" ];
+    requiredSystemFeatures = [ "big-parallel" ] ++ optionals cudaSupport [ "cuda" ];
   }
   ''
     set -euo pipefail
