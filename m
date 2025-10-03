From: "Nikita Uvarov" <uv.nikita@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.systemair: 0.2.0 -> 1.0.6
Date: Fri, 03 Oct 2025 08:22:00 +0000
Message-ID: <448172.patch.0d48bd089a33@nixpkgs.nixlore.dev>
In-Reply-To: <448172@nixpkgs.nixlore.dev>
References: <448172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448172/commits/0d48bd089a3305b2db8076189005d4aff0fa7c1c
X-GitHub-Login: uvNikita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switch to active fork by AN3Orik since original repository is stale.
---
 .../custom-components/systemair/package.nix         | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/systemair/package.nix b/pkgs/servers/home-assistant/custom-components/systemair/package.nix
index e55bb645fa56..4caee8a591c9 100644
--- a/pkgs/servers/home-assistant/custom-components/systemair/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/systemair/package.nix
@@ -1,23 +1,28 @@
 {
   lib,
+  pymodbus,
   buildHomeAssistantComponent,
   fetchFromGitHub,
 }:
 
 buildHomeAssistantComponent rec {
-  owner = "tesharp";
+  owner = "AN3Orik";
   domain = "systemair";
-  version = "0.2.0";
+  version = "1.0.6";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "systemair";
     tag = "v${version}";
-    hash = "sha256-lzFnKPkBOt2fkVGWCj1M/skSr8V39GgDHS+0HD4ACAw=";
+    hash = "sha256-eRRg9V/AlAGTnlvJFUPXilpwyRpE6XAHphJ0qXsTLxU=";
   };
 
+  dependencies = [
+    pymodbus
+  ];
+
   meta = with lib; {
-    changelog = "https://github.com/tesharp/systemair/releases/tag/v${version}";
+    changelog = "https://github.com/AN3Orik/systemair/releases/tag/v${version}";
     description = "Home Assistant component for Systemair SAVE Connect 2";
     homepage = "https://github.com/tesharp/systemair";
     maintainers = with maintainers; [ uvnikita ];
