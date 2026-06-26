From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ci/eval: drop `x86_64-darwin` mention in comments
Date: Fri, 26 Jun 2026 06:55:06 +0000
Message-ID: <535510.patch.1b6593ff4c39@nixpkgs.nixlore.dev>
In-Reply-To: <535510@nixpkgs.nixlore.dev>
References: <535510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535510/commits/1b6593ff4c395e468cdfde30e5b7faec3f07e02f
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/eval/compare/default.nix |  1 -
 ci/eval/compare/utils.nix   | 11 -----------
 2 files changed, 12 deletions(-)

diff --git a/ci/eval/compare/default.nix b/ci/eval/compare/default.nix
index 183e3bab8d41..317e4ec9c7ea 100644
--- a/ci/eval/compare/default.nix
+++ b/ci/eval/compare/default.nix
@@ -123,7 +123,6 @@ let
             aarch64-darwin: ["package1", "package2"],
             aarch64-linux: ["package1", "package2"],
             x86_64-linux: ["package1", "package2", "package3"],
-            x86_64-darwin: ["package1"],
           },
         }
       - step-summary.md: A markdown render of the changes
diff --git a/ci/eval/compare/utils.nix b/ci/eval/compare/utils.nix
index dc7f4b651db7..88822bbc737b 100644
--- a/ci/eval/compare/utils.nix
+++ b/ci/eval/compare/utils.nix
@@ -49,8 +49,6 @@ rec {
         "hello.aarch64-linux"
         "hello.x86_64-linux"
         "hello.aarch64-darwin"
-        "hello.x86_64-darwin"
-        "bye.x86_64-darwin"
         "bye.aarch64-darwin"
         "release-checks"  <- Will be dropped
       ]
@@ -59,9 +57,7 @@ rec {
         { name = "hello"; platform = "aarch64-linux"; packagePath = [ "hello" ]; }
         { name = "hello"; platform = "x86_64-linux"; packagePath = [ "hello" ]; }
         { name = "hello"; platform = "aarch64-darwin"; packagePath = [ "hello" ]; }
-        { name = "hello"; platform = "x86_64-darwin"; packagePath = [ "hello" ]; }
         { name = "bye"; platform = "aarch64-darwin"; packagePath = [ "hello" ]; }
-        { name = "bye"; platform = "x86_64-darwin"; packagePath = [ "hello" ]; }
       ]
   */
   convertToPackagePlatformAttrs =
@@ -76,8 +72,6 @@ rec {
         "hello.aarch64-linux"
         "hello.x86_64-linux"
         "hello.aarch64-darwin"
-        "hello.x86_64-darwin"
-        "bye.x86_64-darwin"
         "bye.aarch64-darwin"
       ]
     into
@@ -101,16 +95,13 @@ rec {
         { name = "hello"; platform = "aarch64-linux"; ... }
         { name = "hello"; platform = "x86_64-linux"; ... }
         { name = "hello"; platform = "aarch64-darwin"; ... }
-        { name = "hello"; platform = "x86_64-darwin"; ... }
         { name = "bye"; platform = "aarch64-darwin"; ... }
-        { name = "bye"; platform = "x86_64-darwin"; ... }
       ]
     into
       {
         aarch64-linux = [ "hello" ];
         x86_64-linux = [ "hello" ];
         aarch64-darwin = [ "hello" "bye" ];
-        x86_64-darwin = [ "hello" "bye" ];
       }
   */
   groupByPlatform =
@@ -126,9 +117,7 @@ rec {
   #   { name = "hello"; platform = "aarch64-linux"; ... }
   #   { name = "hello"; platform = "x86_64-linux"; ... }
   #   { name = "hello"; platform = "aarch64-darwin"; ... }
-  #   { name = "hello"; platform = "x86_64-darwin"; ... }
   #   { name = "bye"; platform = "aarch64-darwin"; ... }
-  #   { name = "bye"; platform = "x86_64-darwin"; ... }
   # ]
   #
   # into
