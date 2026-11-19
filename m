From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/frigate: factor out detector discovery logic
Date: Thu, 19 Nov 2026 16:59:23 +0000
Message-ID: <590523.patch.5640ae2b14ba@nixpkgs.nixlore.dev>
In-Reply-To: <590523@nixpkgs.nixlore.dev>
References: <590523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590523/commits/5640ae2b14bae187a4abd1136b1635ed098cf23d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/video/frigate.nix | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
index d28f3bc1d5f9..64410ee9d4b7 100644
--- a/nixos/modules/services/video/frigate.nix
+++ b/nixos/modules/services/video/frigate.nix
@@ -145,10 +145,25 @@ let
 
   # Discover configured detectors for acceleration support
   detectors = attrValues cfg.settings.detectors or { };
-  withCoralUSB = any (d: d.type == "edgetpu" && hasPrefix "usb" d.device or "") detectors;
-  withCoralPCI = any (d: d.type == "edgetpu" && hasPrefix "pci" d.device or "") detectors;
+  hasDetector =
+    {
+      type,
+      devicePrefix ? null,
+    }:
+    any (
+      d: d.type == type && (devicePrefix == null || hasPrefix devicePrefix (d.device or ""))
+    ) detectors;
+
+  withCoralUSB = hasDetector {
+    type = "edgetpu";
+    devicePrefix = "usb";
+  };
+  withCoralPCI = hasDetector {
+    type = "edgetpu";
+    devicePrefix = "pci";
+  };
   withCoral = withCoralPCI || withCoralUSB;
-  withOpenVINO = any (d: d.type == "openvino") detectors;
+  withOpenVINO = hasDetector { type = "openvino"; };
 in
 
 {
