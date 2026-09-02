From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 79/93] home-assistant-custom-components.spook: 5.0.0 -> 5.4.0
Date: Wed, 02 Sep 2026 20:40:38 +0000
Message-ID: <559280.patch.4c39e6f3dc38@nixpkgs.nixlore.dev>
In-Reply-To: <559280@nixpkgs.nixlore.dev>
References: <559280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559280/commits/4c39e6f3dc38368b0960bc2a6db31737bae8e90b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/frenck/spook/compare/v5.0.0...v5.4.0

Changelog: https://github.com/frenck/spook/releases/tag/v5.4.0
---
 .../custom-components/spook/package.nix            | 14 ++++----------
 1 file changed, 4 insertions(+), 10 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/spook/package.nix b/pkgs/servers/home-assistant/custom-components/spook/package.nix
index c081c4ab4459..a155d2af00b1 100644
--- a/pkgs/servers/home-assistant/custom-components/spook/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/spook/package.nix
@@ -1,22 +1,19 @@
 {
   lib,
   buildHomeAssistantComponent,
+  cronsim,
   fetchFromGitHub,
-  pillow,
-  fnv-hash-fast,
-  psutil-home-assistant,
-  sqlalchemy,
 }:
 buildHomeAssistantComponent rec {
   owner = "frenck";
   domain = "spook";
-  version = "5.0.0";
+  version = "5.4.0";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = domain;
     tag = "v${version}";
-    hash = "sha256-tIVEI5oZcvI0uyCQfajb1WVldkx7aQF8gV0UBWYPUnI=";
+    hash = "sha256-dv9rOpgVu/zT6U7w/anzAwkAa3/LuxAP0Pd1cLiPwxM=";
   };
 
   patches = [ ./remove-sub-integration-symlink-hack.patch ];
@@ -27,10 +24,7 @@ buildHomeAssistantComponent rec {
   '';
 
   dependencies = [
-    pillow
-    fnv-hash-fast
-    psutil-home-assistant
-    sqlalchemy
+    cronsim
   ];
 
   meta = {
