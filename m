From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/93] home-assistant.python3Packages.gazetteer-matcher: init at 1.1.0
Date: Wed, 02 Sep 2026 20:39:28 +0000
Message-ID: <559280.patch.722e2e01d2b1@nixpkgs.nixlore.dev>
In-Reply-To: <559280@nixpkgs.nixlore.dev>
References: <559280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559280/commits/722e2e01d2b1849aa1b1a542432f4d23d44fce76
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix       |  1 +
 .../gazetteer-matcher/default.nix             | 51 +++++++++++++++++++
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/python-modules/gazetteer-matcher/default.nix

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 71771f6758a9..2c23006c486e 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -240,6 +240,7 @@ let
       });
 
       # internal python packages only consumed by home-assistant itself
+      gazetteer-matcher = self.callPackage ./python-modules/gazetteer-matcher { };
       hass-web-proxy-lib = self.callPackage ./python-modules/hass-web-proxy-lib { };
       home-assistant-frontend = self.callPackage ./frontend.nix { };
       home-assistant-intents = self.callPackage ./intents.nix { };
diff --git a/pkgs/servers/home-assistant/python-modules/gazetteer-matcher/default.nix b/pkgs/servers/home-assistant/python-modules/gazetteer-matcher/default.nix
new file mode 100644
index 000000000000..f11e9322b62f
--- /dev/null
+++ b/pkgs/servers/home-assistant/python-modules/gazetteer-matcher/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  home-assistant-intents,
+  pytestCheckHook,
+  pyyaml,
+  setuptools,
+  unicode-rbnf,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "gazetteer-matcher";
+  version = "1.1.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "OHF-Voice";
+    repo = "gazetteer-matcher";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-iy5xybM8ZWlVElC2ubjxdGNj2kgKo1ZTk7Pup8e6WyY=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    home-assistant-intents
+    pyyaml
+    unicode-rbnf
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "gazetteer_matcher"
+  ];
+
+  meta = {
+    changelog = "https://github.com/OHF-Voice/gazetteer-matcher/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    description = "Constraint-driven intent recognizer for Home Assistant voice commands";
+    homepage = "https://github.com/OHF-Voice/gazetteer-matcher";
+    license = lib.licenses.asl20;
+    mainProgram = "gazetteer-match";
+    teams = [ lib.teams.home-assistant ];
+  };
+})
