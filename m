From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] home-assistant-custom-components:simple_pid_controller: init at 1.6.0
Date: Fri, 15 May 2026 12:13:18 +0000
Message-ID: <520418.patch.cdfa681a2f2b@nixpkgs.nixlore.dev>
In-Reply-To: <520418@nixpkgs.nixlore.dev>
References: <520418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520418/commits/cdfa681a2f2b8231cc2b3c6c80cc3d1f96b28f3b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../simple_pid_controller/package.nix         | 40 +++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/simple_pid_controller/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/simple_pid_controller/package.nix b/pkgs/servers/home-assistant/custom-components/simple_pid_controller/package.nix
new file mode 100644
index 000000000000..cf10586862d2
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/simple_pid_controller/package.nix
@@ -0,0 +1,40 @@
+{
+  buildHomeAssistantComponent,
+  lib,
+  fetchFromGitHub,
+  simple-pid,
+  pytestCheckHook,
+  pytest-cov-stub,
+  pytest-homeassistant-custom-component,
+  syrupy,
+}:
+
+buildHomeAssistantComponent (finalAttrs: {
+  owner = "bvweerd";
+  domain = "simple_pid_controller";
+  version = "1.6.0";
+
+  src = fetchFromGitHub {
+    owner = "bvweerd";
+    repo = "simple_pid_controller";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-k/JT3sdGNYETWMat5hoiGv81N77Qz7Ks354vtk5PnvQ=";
+  };
+
+  dependencies = [ simple-pid ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-cov-stub
+    pytest-homeassistant-custom-component
+    syrupy
+  ];
+
+  meta = {
+    changelog = "https://github.com/bvweerd/simple_pid_controller/releases/tag/${finalAttrs.src.tag}";
+    description = "PID Controller integration for Home Assistant";
+    homepage = "https://github.com/bvweerd/simple_pid_controller";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ hexa ];
+  };
+})
