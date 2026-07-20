From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.cover_time_based: init at 4.7.2
Date: Mon, 20 Jul 2026 04:17:31 +0000
Message-ID: <543698.patch.ffc0a728767c@nixpkgs.nixlore.dev>
In-Reply-To: <543698@nixpkgs.nixlore.dev>
References: <543698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543698/commits/ffc0a728767c3ed47b072980667119ae6281a15e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cover_time_based/package.nix              | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/cover_time_based/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/cover_time_based/package.nix b/pkgs/servers/home-assistant/custom-components/cover_time_based/package.nix
new file mode 100644
index 000000000000..b66d33f15128
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/cover_time_based/package.nix
@@ -0,0 +1,39 @@
+{
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  lib,
+  pytest-homeassistant-custom-component,
+  pytestCheckHook,
+}:
+
+buildHomeAssistantComponent (finalAttrs: {
+  owner = "Sese-Schneider";
+  domain = "cover_time_based";
+  version = "4.7.2";
+
+  src = fetchFromGitHub {
+    inherit (finalAttrs) owner;
+    repo = "ha-cover-time-based";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-c5uX/DIuG9srL/F8llMio84iePjEh+3w7n+JHk7bJHc=";
+  };
+
+  nativeCheckInputs = [
+    pytest-homeassistant-custom-component
+    pytestCheckHook
+  ];
+
+  disabledTestPaths = [
+    # no need to test development scripts
+    "tests/test_bump_dev_script.py"
+    "tests/test_release_script.py"
+  ];
+
+  meta = {
+    changelog = "https://github.com/Sese-Schneider/ha-cover-time-based/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    description = "Integration which allows cover control based on time";
+    homepage = "https://github.com/Sese-Schneider/ha-cover-time-based";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.dotlambda ];
+  };
+})
