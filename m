From: "9R" <git@9-r.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-custom-components.hochwasserportal: init at 1.0.8
Date: Wed, 15 Jul 2026 12:46:23 +0000
Message-ID: <542228.patch.6d049037cc8a@nixpkgs.nixlore.dev>
In-Reply-To: <542228@nixpkgs.nixlore.dev>
References: <542228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542228/commits/6d049037cc8a51d433643fef1538dff15514a336
X-GitHub-Login: 9R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hochwasserportal/package.nix              | 38 +++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/hochwasserportal/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/hochwasserportal/package.nix b/pkgs/servers/home-assistant/custom-components/hochwasserportal/package.nix
new file mode 100644
index 000000000000..f5a1dc628e23
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/hochwasserportal/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  pytest-homeassistant-custom-component,
+
+  # dependency
+  lhpapi,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "stephan192";
+  domain = "hochwasserportal";
+  version = "1.0.8";
+
+  src = fetchFromGitHub {
+    owner = "stephan192";
+    repo = "hochwasserportal";
+    tag = "v${version}";
+    hash = "sha256-q2usHeWcx/1UrM7MQ156SFy8cFIiCcsmIr6721hzSLI=";
+  };
+
+  dependencies = [
+    lhpapi
+  ];
+
+  nativeCheckInputs = [
+    pytest-homeassistant-custom-component
+  ];
+
+  meta = {
+    changelog = "https://github.com/stephan192/hochwasserportal/releases/tag/${version}";
+    description = "Home Assistant integration for Länderübergreifendes Hochwasser Portal";
+    homepage = "https://github.com/stephan192/hochwasserportal";
+    maintainers = with lib.maintainers; [ _9R ];
+    license = lib.licenses.mit;
+  };
+}
