From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/16] home-assistant-custom-components.fellow: 0-unstable-2026-01-11 -> 1.2.1
Date: Fri, 23 Jan 2026 21:40:50 +0000
Message-ID: <483194.patch.dce820c5c01e@nixpkgs.nixlore.dev>
In-Reply-To: <483194@nixpkgs.nixlore.dev>
References: <483194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483194/commits/dce820c5c01efe83b36ffd890bb1e3a806145364
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NewsGuyTor/FellowAiden-HomeAssistant/compare/3a999d0e761fa1e791339753d3ccc9938adf27f6...v1.2.1

Changelog: https://github.com/NewsGuyTor/FellowAiden-HomeAssistant/releases/tag/v1.2.1
---
 .../home-assistant/custom-components/fellow/package.nix  | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/fellow/package.nix b/pkgs/servers/home-assistant/custom-components/fellow/package.nix
index 31ff24b090f3..416bea768d9f 100644
--- a/pkgs/servers/home-assistant/custom-components/fellow/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/fellow/package.nix
@@ -7,16 +7,16 @@
   pydantic,
 }:
 
-buildHomeAssistantComponent {
+buildHomeAssistantComponent rec {
   owner = "NewsGuyTor";
   domain = "fellow";
-  version = "0-unstable-2026-01-11";
+  version = "1.2.1";
 
   src = fetchFromGitHub {
     owner = "NewsGuyTor";
     repo = "FellowAiden-HomeAssistant";
-    rev = "3a999d0e761fa1e791339753d3ccc9938adf27f6";
-    hash = "sha256-2sR8LQsV+qXrmuhr2uKuzBhM6G9IySJVA/UjRr4crDQ=";
+    tag = "v${version}";
+    hash = "sha256-cGyGobR0lMNReWCxK7RzeqsnYJZQNRPjYqirLHjeCFI=";
   };
 
   passthru.updateScript = unstableGitUpdater { };
@@ -27,6 +27,7 @@ buildHomeAssistantComponent {
   ];
 
   meta = {
+    changelog = "https://github.com/NewsGuyTor/FellowAiden-HomeAssistant/releases/tag/${src.tag}";
     description = "Home Assistant integration for Fellow Aiden coffee brewer";
     homepage = "https://github.com/NewsGuyTor/FellowAiden-HomeAssistant";
     license = lib.licenses.gpl3Only;
