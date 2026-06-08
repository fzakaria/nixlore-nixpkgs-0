From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-custom-components.opendisplay: init at 2.0.2
Date: Mon, 08 Jun 2026 21:10:38 +0000
Message-ID: <529666.patch.55fda864571a@nixpkgs.nixlore.dev>
In-Reply-To: <529666@nixpkgs.nixlore.dev>
References: <529666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529666/commits/55fda864571a7ce5e1e2f70fc0133e1583a28e6e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/opendisplay/package.nix | 79 +++++++++++++++++++
 1 file changed, 79 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/opendisplay/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/opendisplay/package.nix b/pkgs/servers/home-assistant/custom-components/opendisplay/package.nix
new file mode 100644
index 000000000000..ce0781ea8beb
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/opendisplay/package.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+
+  # dependencies
+  bleak,
+  bleak-retry-connector,
+  python-resize-image,
+  numpy,
+  qrcode,
+  requests-toolbelt,
+  websocket-client,
+  websockets,
+
+  # tests
+  pytest-asyncio,
+  pytest-homeassistant-custom-component,
+  pytestCheckHook,
+}:
+
+buildHomeAssistantComponent (finalAttrs: {
+  owner = "OpenDisplay";
+  domain = "opendisplay";
+  version = "2.0.2";
+
+  src = fetchFromGitHub {
+    inherit (finalAttrs) owner;
+    repo = "Home_Assistant_Integration";
+    tag = finalAttrs.version;
+    hash = "sha256-EmcDY31cTWK+JRErM6EWO0jrQvIaxKXgeI6i5qiwYGU=";
+  };
+
+  dependencies = [
+    bleak
+    bleak-retry-connector
+    numpy
+    python-resize-image
+    qrcode
+    requests-toolbelt
+    websocket-client
+    websockets
+  ]
+  ++ qrcode.optional-dependencies.pil;
+
+  ignoreVersionRequirement = [
+    "qrcode"
+    "websocket-client"
+  ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytest-homeassistant-custom-component
+    pytestCheckHook
+  ];
+
+  disabledTestPaths = [
+    # Probably mismatch in fontconfig priorities
+    "tests/drawcustom/text_multiline_test.py::test_text_multiline_delimiter" # AssertionError: Multiline text with delimiter rendering failed
+    "tests/drawcustom/text_multiline_test.py::test_text_multiline_empty_line" # AssertionError: Multiline text with empty line rendering failed
+    "tests/drawcustom/text_multiline_test.py::test_text_multiline_delimiter_and_newline" # AssertionError: Multiline text with delimiter and newline rendering failed
+    "tests/drawcustom/text_test.py::test_small_font_size" # AssertionError: Small font size rendering failed
+    "tests/drawcustom/text_test.py::test_large_font_size" # AssertionError: Large font size rendering failed
+    "tests/drawcustom/text_test.py::test_text_wrapping" # AssertionError: Text wrapping failed
+    "tests/drawcustom/text_test.py::test_text_wrapping_with_anchor" # AssertionError: Text wrapping failed
+    "tests/drawcustom/text_test.py::test_text_with_special_characters" # AssertionError: Special characters rendering failed
+    "tests/drawcustom/text_test.py::test_text_percentage" # AssertionError: Text with percentage rendering failed
+    "tests/drawcustom/text_test.py::test_text_anchors" # AssertionError: Text anchor points failed
+    "tests/drawcustom/text_test.py::test_text_truncate" # AssertionError: Text truncation failed
+  ];
+
+  meta = {
+    description = "Home Assistant Integration for OpenDisplay";
+    homepage = "https://github.com/OpenDisplay/Home_Assistant_Integration";
+    changelog = "https://github.com/OpenDisplay/Home_Assistant_Integration/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ hexa ];
+  };
+})
