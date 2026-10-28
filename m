From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flash-attn: fix build
Date: Wed, 28 Oct 2026 20:46:33 +0000
Message-ID: <580227.patch.0222315e8685@nixpkgs.nixlore.dev>
In-Reply-To: <580227@nixpkgs.nixlore.dev>
References: <580227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580227/commits/0222315e8685914603d91f99ff8c4532c143851f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flash-attn/default.nix     | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/flash-attn/default.nix b/pkgs/development/python-modules/flash-attn/default.nix
index 71fcda81f92f..98163abfcd32 100644
--- a/pkgs/development/python-modules/flash-attn/default.nix
+++ b/pkgs/development/python-modules/flash-attn/default.nix
@@ -39,11 +39,20 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
     hash = "sha256-bMFvcVpOMSM0YrU7pmtwNWDubhdbWVqiu9DsPF3J1Hg=";
   };
 
-  # Avoid that MAX_JOBS could be ignored with future updates
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace-fail '"psutil",' ""
-  '';
+  postPatch =
+    # Avoid that MAX_JOBS could be ignored with future updates
+    ''
+      substituteInPlace setup.py \
+        --replace-fail '"psutil",' ""
+    ''
+    # torch>=2.13 headers require C++20
+    # https://github.com/Dao-AILab/flash-attention/pull/2899
+    + ''
+      substituteInPlace setup.py \
+        --replace-fail \
+          '"-std=c++17"' \
+          '"-std=c++20"'
+    '';
 
   preConfigure = ''
     export MAX_JOBS="$NIX_BUILD_CORES"
