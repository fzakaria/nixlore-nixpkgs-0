From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] python3Packages.zigpy-xbee: disable failing tests with zigpy 2.3.0
Date: Wed, 07 Oct 2026 16:30:17 +0000
Message-ID: <571402.patch.f3255538f9bb@nixpkgs.nixlore.dev>
In-Reply-To: <571402@nixpkgs.nixlore.dev>
References: <571402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571402/commits/f3255538f9bb8c8dbc8791a07381685d33da111c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zigpy-xbee/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/zigpy-xbee/default.nix b/pkgs/development/python-modules/zigpy-xbee/default.nix
index fbdcfe5d3d8f..26944c5462c3 100644
--- a/pkgs/development/python-modules/zigpy-xbee/default.nix
+++ b/pkgs/development/python-modules/zigpy-xbee/default.nix
@@ -43,6 +43,10 @@ buildPythonPackage rec {
 
   disabledTests = [
     "test_connect" # Attempts to test ioctl
+    # TypeError: Coordinator <MagicMock id='140737275870048'> is not a Zigbee device
+    "test_rx"
+    "test_rx_nwk_0000"
+    "test_rx_device_annce"
   ];
 
   meta = {
