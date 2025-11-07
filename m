From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] opencv.tests: disable calib3d due to excessive runtime
Date: Fri, 07 Nov 2025 22:29:59 +0000
Message-ID: <459592.patch.742317f130e7@nixpkgs.nixlore.dev>
In-Reply-To: <459592@nixpkgs.nixlore.dev>
References: <459592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459592/commits/742317f130e775ecb49be4f810fd22bf9c0ab5b2
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/opencv/tests.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/opencv/tests.nix b/pkgs/development/libraries/opencv/tests.nix
index 4499b72aa31e..e6d3d88f65f3 100644
--- a/pkgs/development/libraries/opencv/tests.nix
+++ b/pkgs/development/libraries/opencv/tests.nix
@@ -49,7 +49,7 @@ runCommand "opencv4-tests"
     inherit runAccuracyTests;
 
     accuracyTestNames = [
-      "calib3d"
+      # "calib3d" # reached a month of CPU time without completing
       "core"
       "features2d"
       "flann"
@@ -69,7 +69,7 @@ runCommand "opencv4-tests"
     inherit runPerformanceTests;
 
     performanceTestNames = [
-      "calib3d"
+      # "calib3d" # reached a month of CPU time without completing
       "core"
       "features2d"
       "imgcodecs"
