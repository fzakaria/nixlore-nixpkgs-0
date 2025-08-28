From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 82/99] cudaPackages.tests.redists-installed: some packages may have dependents which are unavailable
Date: Thu, 28 Aug 2025 00:24:42 +0000
Message-ID: <437723.patch.68aefe6693d4@nixpkgs.nixlore.dev>
In-Reply-To: <437723@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723/commits/68aefe6693d4b4f00323ccc8b1dd9a1cddeca6eb
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 .../cuda-modules/packages/tests/redists-installed.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/cuda-modules/packages/tests/redists-installed.nix b/pkgs/development/cuda-modules/packages/tests/redists-installed.nix
index 5ef1cde8ae31..84c25c6b9f0e 100644
--- a/pkgs/development/cuda-modules/packages/tests/redists-installed.nix
+++ b/pkgs/development/cuda-modules/packages/tests/redists-installed.nix
@@ -10,7 +10,16 @@
 let
   # redists-unpacked has already found all the names of the redistributables
   availableRedistsForPlatform = lib.filterAttrs (
-    _: value: value.meta.available or false
+    _: value:
+    let
+      canInstantiate =
+        (builtins.tryEval (
+          builtins.deepSeq ((value.drvPath or null) != null) ((value.drvPath or null) != null)
+        )).value;
+    in
+    lib.warnIfNot canInstantiate
+      "Package ${value.name} is unavailable and will not be included in redists-installed"
+      canInstantiate
   ) tests.redists-unpacked.passthru.redistsForPlatform;
 
   mkOutputs =
