From: "Matej Urbas" <matej.urbas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] home-assistant-custom-components.mypyllant: init at 0.9.9
Date: Thu, 04 Dec 2025 06:54:39 +0000
Message-ID: <467747.patch.c3d3b88b073c@nixpkgs.nixlore.dev>
In-Reply-To: <467747@nixpkgs.nixlore.dev>
References: <467747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467747/commits/c3d3b88b073c46409f47569586c69eff8ed6aa81
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/mypyllant/package.nix   | 52 +++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/mypyllant/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/mypyllant/package.nix b/pkgs/servers/home-assistant/custom-components/mypyllant/package.nix
new file mode 100644
index 000000000000..e16c0fb998c8
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/mypyllant/package.nix
@@ -0,0 +1,52 @@
+{
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  lib,
+
+  # dependencies
+  mypyllant,
+  voluptuous,
+
+  # tests
+  aioresponses,
+  polyfactory,
+  pytest-cov-stub,
+  pytest-homeassistant-custom-component,
+  pytest-xdist,
+  pytestCheckHook,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "signalkraft";
+  domain = "mypyllant";
+  version = "0.9.9";
+
+  src = fetchFromGitHub {
+    owner = "signalkraft";
+    repo = "mypyllant-component";
+    tag = "v${version}";
+    hash = "sha256-6T8SGAP2535VqZmvSeITpMIa0SBJhnWsOKM1Y66WhHE=";
+  };
+
+  dependencies = [
+    mypyllant
+    voluptuous
+  ];
+
+  nativeCheckInputs = [
+    aioresponses
+    polyfactory
+    pytest-cov-stub
+    pytest-homeassistant-custom-component
+    pytest-xdist
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "Unofficial Home Assistant integration for interacting with myVAILLANT";
+    changelog = "https://github.com/signalkraft/mypyllant-component/releases/tag/${src.tag}";
+    homepage = "https://github.com/signalkraft/mypyllant-component";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ urbas ];
+  };
+}
