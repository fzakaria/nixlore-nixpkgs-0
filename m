From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.mmcv: skip crashing test on x86_64-darwin
Date: Mon, 02 Feb 2026 16:58:26 +0000
Message-ID: <486329.patch.2603a3abe4bc@nixpkgs.nixlore.dev>
In-Reply-To: <486329@nixpkgs.nixlore.dev>
References: <486329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486329/commits/2603a3abe4bc7c4ff5001ab83dadacb6e9a194cb
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mmcv/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/mmcv/default.nix b/pkgs/development/python-modules/mmcv/default.nix
index 83fa155edc87..2f1984589ca5 100644
--- a/pkgs/development/python-modules/mmcv/default.nix
+++ b/pkgs/development/python-modules/mmcv/default.nix
@@ -140,6 +140,10 @@ buildPythonPackage (finalAttrs: {
     "test_ycbcr2rgb"
     "test_ycbcr2bgr"
     "test_tensor2imgs"
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
+    # Fatal Python error: Segmentation fault
+    "test_transform"
   ];
 
   meta = {
