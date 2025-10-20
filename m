From: "Andrew Zah" <zah@andrewzah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tiscamera: fix build issue due to cmake 4
Date: Mon, 20 Oct 2025 14:01:45 +0000
Message-ID: <453875.patch.d7b4f13e1401@nixpkgs.nixlore.dev>
In-Reply-To: <453875@nixpkgs.nixlore.dev>
References: <453875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453875/commits/d7b4f13e14017c19da56a8af17323209b7c890da
X-GitHub-Login: andrewzah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tiscamera/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ti/tiscamera/package.nix b/pkgs/by-name/ti/tiscamera/package.nix
index 07f3d5cc9e5d..c6703b03e00b 100644
--- a/pkgs/by-name/ti/tiscamera/package.nix
+++ b/pkgs/by-name/ti/tiscamera/package.nix
@@ -109,6 +109,7 @@ stdenv.mkDerivation rec {
     "-DTCAM_INTERNAL_ARAVIS=OFF"
     "-DTCAM_ARAVIS_USB_VISION=${if withAravis && withAravisUsbVision then "ON" else "OFF"}"
     "-DTCAM_INSTALL_FORCE_PREFIX=ON"
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.10"
   ];
 
   env.CXXFLAGS = "-include cstdint";
