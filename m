From: "Jeremy Fleischman" <me@jfly.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] home-assistant-custom-components.opensprinkler: 1.6.1 -> 2.2.0
Date: Thu, 03 Sep 2026 16:55:45 +0000
Message-ID: <559596.patch.6d91132e3ef9@nixpkgs.nixlore.dev>
In-Reply-To: <559596@nixpkgs.nixlore.dev>
References: <559596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559596/commits/6d91132e3ef91231b2a21162917f848428f1b68f
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added new `suntime` dependency, introduced in
<https://github.com/vinteo/hass-opensprinkler/commit/3eb4627333b9263d4fb2a15bf42dbad87dfa5924>.

Diff: https://github.com/vinteo/hass-opensprinkler/compare/v1.6.1...v2.2.0

Changelog: https://github.com/vinteo/hass-opensprinkler/releases/tag/v2.2.0
---
 .../custom-components/opensprinkler/package.nix        | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/opensprinkler/package.nix b/pkgs/servers/home-assistant/custom-components/opensprinkler/package.nix
index 9c01bd2f982c..926269f26cad 100644
--- a/pkgs/servers/home-assistant/custom-components/opensprinkler/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/opensprinkler/package.nix
@@ -3,22 +3,28 @@
   fetchFromGitHub,
   buildHomeAssistantComponent,
   pyopensprinkler,
+  suntime,
 }:
 
 buildHomeAssistantComponent rec {
   owner = "vinteo";
   domain = "opensprinkler";
-  version = "1.6.1";
+  version = "2.2.0";
 
   src = fetchFromGitHub {
     owner = "vinteo";
     repo = "hass-opensprinkler";
     tag = "v${version}";
-    hash = "sha256-XpiT9C0SkgQBDML62D4SbRRFaqefVdGORbYGZLlyFZk=";
+    hash = "sha256-zpeFccpspWddcAkUvP659Ch38U79RwiWi6KiOyqbRII=";
   };
 
   dependencies = [
     pyopensprinkler
+    suntime
+  ];
+
+  ignoreVersionRequirement = [
+    "suntime" # https://github.com/vinteo/hass-opensprinkler/issues/393
   ];
 
   meta = {
