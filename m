From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 68/93] home-assistant-custom-components.better_thermostat: 1.8.2 -> 1.9.2
Date: Wed, 02 Sep 2026 20:40:27 +0000
Message-ID: <559280.patch.c443c6d2d9ba@nixpkgs.nixlore.dev>
In-Reply-To: <559280@nixpkgs.nixlore.dev>
References: <559280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559280/commits/c443c6d2d9baebd7c3fc2f02ad95818a408a6833
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/KartoffelToby/better_thermostat/compare/1.8.2...1.9.2

Changelog: https://github.com/KartoffelToby/better_thermostat/releases/tag/1.9.2
---
 .../custom-components/better_thermostat/package.nix      | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/better_thermostat/package.nix b/pkgs/servers/home-assistant/custom-components/better_thermostat/package.nix
index f18d33475c4c..2fd884a549af 100644
--- a/pkgs/servers/home-assistant/custom-components/better_thermostat/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/better_thermostat/package.nix
@@ -3,20 +3,25 @@
   fetchFromGitHub,
   lib,
   gitUpdater,
+  numpy,
 }:
 
 buildHomeAssistantComponent rec {
   owner = "KartoffelToby";
   domain = "better_thermostat";
-  version = "1.8.2";
+  version = "1.9.2";
 
   src = fetchFromGitHub {
     owner = "KartoffelToby";
     repo = "better_thermostat";
     tag = version;
-    hash = "sha256-agGCRIhCVRJWFXdva4lOjeM1Qh7LvYBowGi7LiatnMU=";
+    hash = "sha256-n2U2TRUz7hVUsC0eihWdqyuhtK7uOrKOsS4A1iVxmOk=";
   };
 
+  dependencies = [
+    numpy
+  ];
+
   passthru.updateScript = gitUpdater {
     ignoredVersions = "(Alpha|Beta|alpha|beta).*";
   };
