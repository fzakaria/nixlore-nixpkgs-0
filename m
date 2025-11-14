From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {go,go_latest}: Default to gccgo on platforms that normal Go doesn't support
Date: Fri, 14 Nov 2025 17:25:50 +0000
Message-ID: <461644.patch.5d4c1447ccf3@nixpkgs.nixlore.dev>
In-Reply-To: <461644@nixpkgs.nixlore.dev>
References: <461644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461644/commits/5d4c1447ccf33f68268f402377c8a24eb3c1423e
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And change buildGoModule & buildGoLatestModule to use the corresponding go & go_latest attributes,
instead of manually keeping the used Go versions in sync.
---
 pkgs/top-level/all-packages.nix | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d79a0a739829..d7e61bc4b4a6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8793,11 +8793,23 @@ with pkgs;
   ### DEVELOPMENT / GO
 
   # the unversioned attributes should always point to the same go version
-  go = go_1_25;
-  buildGoModule = buildGo125Module;
+  go =
+    let
+      normalGo = go_1_25;
+    in
+    if (lib.meta.availableOn stdenv.hostPlatform normalGo) then normalGo else gccgo;
+  buildGoModule = callPackage ../build-support/go/module.nix {
+    inherit (buildPackages) go;
+  };
 
-  go_latest = go_1_25;
-  buildGoLatestModule = buildGo125Module;
+  go_latest =
+    let
+      normalGo = go_1_25;
+    in
+    if (lib.meta.availableOn stdenv.hostPlatform normalGo) then normalGo else gccgo;
+  buildGoLatestModule = callPackage ../build-support/go/module.nix {
+    go = buildPackages.go_latest;
+  };
 
   go_1_24 = callPackage ../development/compilers/go/1.24.nix { };
   buildGo124Module = callPackage ../build-support/go/module.nix {
