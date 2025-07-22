From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-custom-components.solarman: init at 1.5.1
Date: Tue, 22 Jul 2025 10:55:31 +0000
Message-ID: <427419.patch.41b5af93f132@nixpkgs.nixlore.dev>
In-Reply-To: <427419@nixpkgs.nixlore.dev>
References: <427419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427419/commits/41b5af93f132e7e77255b233761934a962afa2d5
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 .../custom-components/solarman/package.nix    | 33 +++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/solarman/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/solarman/package.nix b/pkgs/servers/home-assistant/custom-components/solarman/package.nix
new file mode 100644
index 000000000000..2ae609686f98
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/solarman/package.nix
@@ -0,0 +1,33 @@
+{
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  lib,
+  pysolarmanv5,
+  pyyaml,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "StephanJoubert";
+  domain = "solarman";
+  version = "1.5.1";
+
+  src = fetchFromGitHub {
+    owner = "StephanJoubert";
+    repo = "home_assistant_solarman";
+    tag = version;
+    hash = "sha256-+znRq7LGIxbxMEypIRqbIMgV8H4OyiOakmExx1aHEl8=";
+  };
+
+  dependencies = [
+    pysolarmanv5
+    pyyaml
+  ];
+
+  meta = {
+    description = "Home Assistant component for Solarman collectors used with a variety of inverters";
+    changelog = "https://github.com/StephanJoubert/home_assistant_solarman/releases/tag/${version}";
+    homepage = "https://github.com/StephanJoubert/home_assistant_solarman";
+    maintainers = with lib.maintainers; [ Scrumplex ];
+    license = lib.licenses.asl20;
+  };
+}
