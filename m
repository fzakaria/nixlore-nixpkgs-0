From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.blueprints-updater: 2.10.1 -> 2.11.1
Date: Tue, 04 Aug 2026 13:55:21 +0000
Message-ID: <549153.patch.6a9bb56b3c64@nixpkgs.nixlore.dev>
In-Reply-To: <549153@nixpkgs.nixlore.dev>
References: <549153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549153/commits/6a9bb56b3c64adf7d0e5f40525baa71a582bae18
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/luuquangvu/blueprints-updater/compare/2.10.1...2.11.1

Changelog: https://github.com/luuquangvu/blueprints-updater/releases/tag/2.11.1
---
 .../custom-components/blueprints-updater/package.nix   | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/blueprints-updater/package.nix b/pkgs/servers/home-assistant/custom-components/blueprints-updater/package.nix
index cd42836c704f..838e567486aa 100644
--- a/pkgs/servers/home-assistant/custom-components/blueprints-updater/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/blueprints-updater/package.nix
@@ -2,24 +2,25 @@
   lib,
   buildHomeAssistantComponent,
   fetchFromGitHub,
-  httpx,
   home-assistant,
+  httpx,
+  pytest-asyncio,
   pytest-cov-stub,
   pytest-homeassistant-custom-component,
-  pytest-asyncio,
+  pytest-xdist,
   pytestCheckHook,
 }:
 
 buildHomeAssistantComponent rec {
   owner = "luuquangvu";
   domain = "blueprints_updater";
-  version = "2.10.1";
+  version = "2.11.1";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "blueprints-updater";
     tag = version;
-    hash = "sha256-MhhdWvSV+oyDxYGGj0IcqP5bymCjNCVTNIzvHdRKesU=";
+    hash = "sha256-hFBOmjbhw8HECJLj/MmgCzCb1rVlh7k/oI9v20HuYlI=";
   };
 
   patches = [
@@ -41,6 +42,7 @@ buildHomeAssistantComponent rec {
     pytest-asyncio
     pytest-cov-stub
     pytest-homeassistant-custom-component
+    pytest-xdist
     pytestCheckHook
   ];
 
