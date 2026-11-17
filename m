From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] home-assistant-custom-components.opendisplay: disable failing tests
Date: Tue, 17 Nov 2026 16:40:28 +0000
Message-ID: <589577.patch.460fb0b403b9@nixpkgs.nixlore.dev>
In-Reply-To: <589577@nixpkgs.nixlore.dev>
References: <589577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589577/commits/460fb0b403b9dce8192ca3c24b2b7c5563831cdc
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/opendisplay/package.nix               | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/servers/home-assistant/custom-components/opendisplay/package.nix b/pkgs/servers/home-assistant/custom-components/opendisplay/package.nix
index 314c56266d43..b936b5db8832 100644
--- a/pkgs/servers/home-assistant/custom-components/opendisplay/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/opendisplay/package.nix
@@ -67,6 +67,12 @@ buildHomeAssistantComponent (finalAttrs: {
   ]
   ++ (home-assistant.getPackages "usb" home-assistant.python3Packages);
 
+  disabledTests = [
+    # new `compat_name` attribute in entity registry since 2026.11.0
+    "test_sensor_entities_usb_device"
+    "test_sensor_entities_battery_device"
+  ];
+
   disabledTestPaths = [
     # Probably mismatch in fontconfig priorities
     "tests/drawcustom/text_multiline_test.py::test_text_multiline_delimiter" # AssertionError: Multiline text with delimiter rendering failed
