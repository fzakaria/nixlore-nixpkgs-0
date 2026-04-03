From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/15] home-assistant-custom-components.waste_collection_schedule: 2.12.1 -> 2.13.0
Date: Fri, 03 Apr 2026 22:52:45 +0000
Message-ID: <506428.patch.47b2e5b7f52c@nixpkgs.nixlore.dev>
In-Reply-To: <506428@nixpkgs.nixlore.dev>
References: <506428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506428/commits/47b2e5b7f52c99d9fc5739bba11c488ee6f62a94
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mampfes/hacs_waste_collection_schedule/compare/2.12.1...2.13.0

Changelog: https://github.com/mampfes/hacs_waste_collection_schedule/releases/tag/2.13.0
---
 .../waste_collection_schedule/package.nix     | 23 +++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/waste_collection_schedule/package.nix b/pkgs/servers/home-assistant/custom-components/waste_collection_schedule/package.nix
index cb65fb41b95e..b8777bce765b 100644
--- a/pkgs/servers/home-assistant/custom-components/waste_collection_schedule/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/waste_collection_schedule/package.nix
@@ -3,36 +3,51 @@
   buildHomeAssistantComponent,
   fetchFromGitHub,
   beautifulsoup4,
-  cloudscraper,
+  curl-cffi,
+  homeassistant,
   icalendar,
   icalevents,
+  jinja2,
   lxml,
+  pdfminer-six,
   pycryptodome,
   pypdf,
+  pytestCheckHook,
+  pyyaml,
+  requests,
 }:
 
 buildHomeAssistantComponent rec {
   owner = "mampfes";
   domain = "waste_collection_schedule";
-  version = "2.12.1";
+  version = "2.13.0";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "hacs_waste_collection_schedule";
     tag = version;
-    hash = "sha256-mR8UCDQDQBMYCxIA8DKLhD+u9utfMx+woS5L2E7mxXM=";
+    hash = "sha256-Tl9Z48d+OjyHmk0e6ALz/ywWHgzUhX+rhKjwZh4INo4=";
   };
 
   dependencies = [
     beautifulsoup4
-    cloudscraper
+    curl-cffi
     icalendar
     icalevents
     lxml
+    pdfminer-six
     pycryptodome
     pypdf
   ];
 
+  nativeCheckInputs = [
+    homeassistant
+    jinja2
+    pytestCheckHook
+    pyyaml
+    requests
+  ];
+
   meta = {
     changelog = "https://github.com/mampfes/hacs_waste_collection_schedule/releases/tag/${version}";
     description = "Home Assistant integration framework for (garbage collection) schedules";
