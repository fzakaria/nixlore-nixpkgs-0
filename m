From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] python3Packages.torch: move vulkan-{headers,loader} to buildInputs
Date: Sat, 12 Sep 2026 22:41:54 +0000
Message-ID: <562708.patch.04b3e120f79b@nixpkgs.nixlore.dev>
In-Reply-To: <562708@nixpkgs.nixlore.dev>
References: <562708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562708/commits/04b3e120f79b8bad1334999927d33b4cc3b75138
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/torch/source/default.nix            | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
index 7b17e8752b28..723c84c696d7 100644
--- a/pkgs/development/python-modules/torch/source/default.nix
+++ b/pkgs/development/python-modules/torch/source/default.nix
@@ -642,6 +642,10 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
   ++ lib.optionals rocmSupport [
     rocmtoolkit_joined
     rocmPackages.clr # Added separately so setup hook applies
+  ]
+  ++ lib.optionals vulkanSupport [
+    vulkan-headers
+    vulkan-loader
   ];
 
   dependencies = [
@@ -662,11 +666,7 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
     six
     tensorboard
   ]
-  ++ lib.optionals tritonSupport [ _tritonEffective ]
-  ++ lib.optionals vulkanSupport [
-    vulkan-headers
-    vulkan-loader
-  ];
+  ++ lib.optionals tritonSupport [ _tritonEffective ];
 
   propagatedCxxBuildInputs =
     [ ] ++ lib.optionals MPISupport [ mpi ] ++ lib.optionals rocmSupport [ rocmtoolkit_joined ];
