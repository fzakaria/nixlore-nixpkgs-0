From: "James Orr" <orrjamesw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frigate: fix openvino model path
Date: Sat, 14 Nov 2026 22:23:58 +0000
Message-ID: <588380.patch.85153d007c07@nixpkgs.nixlore.dev>
In-Reply-To: <588380@nixpkgs.nixlore.dev>
References: <588380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588380/commits/85153d007c0767c28e90f5738569f3c9431eb85b
X-GitHub-Login: ojw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was typo'd with mobilnet vs mobilenet.
---
 .../models/openvino/ssdlite_mobilenet_v2_coco/package.nix       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/frigate/models/openvino/ssdlite_mobilenet_v2_coco/package.nix b/pkgs/by-name/fr/frigate/models/openvino/ssdlite_mobilenet_v2_coco/package.nix
index c961d1291e8a..4092b04a3820 100644
--- a/pkgs/by-name/fr/frigate/models/openvino/ssdlite_mobilenet_v2_coco/package.nix
+++ b/pkgs/by-name/fr/frigate/models/openvino/ssdlite_mobilenet_v2_coco/package.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
-    model = "${finalAttrs.finalPackage}/ssdlite_mobilnet_v2.xml";
+    model = "${finalAttrs.finalPackage}/ssdlite_mobilenet_v2.xml";
     labelmap = fetchurl {
       url = "https://github.com/openvinotoolkit/open_model_zoo/raw/master/data/dataset_classes/coco_91cl_bkgr.txt";
       hash = "sha256-cQBhlxYm2yS6s7rm/06c5uZmUFZZkBI/P4bxLThbN9E=";
