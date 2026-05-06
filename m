From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/73] home-assistant-custom-components.ecoflow_cloud: 1.3.0 -> 1.4.1
Date: Wed, 06 May 2026 16:42:36 +0000
Message-ID: <517365.patch.cf7ac3d3a0ad@nixpkgs.nixlore.dev>
In-Reply-To: <517365@nixpkgs.nixlore.dev>
References: <517365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517365/commits/cf7ac3d3a0ade5b4415a86f03932a98b70a8f331
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tolwi/hassio-ecoflow-cloud/compare/v1.3.0...v1.4.1

Changelog: https://github.com/tolwi/hassio-ecoflow-cloud/releases/tag/v1.4.1
---
 .../custom-components/ecoflow_cloud/package.nix           | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/ecoflow_cloud/package.nix b/pkgs/servers/home-assistant/custom-components/ecoflow_cloud/package.nix
index 80b9059824d1..9d5678e42f20 100644
--- a/pkgs/servers/home-assistant/custom-components/ecoflow_cloud/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/ecoflow_cloud/package.nix
@@ -11,15 +11,19 @@
 buildHomeAssistantComponent rec {
   owner = "tolwi";
   domain = "ecoflow_cloud";
-  version = "1.3.0";
+  version = "1.4.1";
 
   src = fetchFromGitHub {
     owner = "tolwi";
     repo = "hassio-ecoflow-cloud";
     tag = "v${version}";
-    hash = "sha256-CVm5+zLWN/ayhHRNFUr4PLwedwf4GJXvLOFgrh2qxAc=";
+    hash = "sha256-vN+po7S+/QxAHnVHJ0EpQGoxXBmcKNMRTCOPdeZ0f90=";
   };
 
+  ignoreVersionRequirement = [
+    "protobuf"
+  ];
+
   dependencies = [
     jsonpath-ng
     paho-mqtt
