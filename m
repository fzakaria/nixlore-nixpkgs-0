From: "linuxissuper" <m+nix@linuxistcool.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] music-assistant: enable wiim provider tests
Date: Thu, 17 Sep 2026 21:39:06 +0000
Message-ID: <564352.patch.9515aa3cb43e@nixpkgs.nixlore.dev>
In-Reply-To: <564352@nixpkgs.nixlore.dev>
References: <564352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564352/commits/9515aa3cb43e2261899b5e236431bc19d0ad1455
X-GitHub-Login: linuxissuper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pywiim is now packaged, so the wiim/LinkPlay provider's dependencies
are complete. Add it to the provider's dependency list and re-enable
its previously-disabled test suite.

Assisted-by: Claude Code (Sonnet 5)
---
 pkgs/by-name/mu/music-assistant/package.nix   | 2 +-
 pkgs/by-name/mu/music-assistant/providers.nix | 3 ++-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
index 5ec0e8f640b1..47d2e292ccb9 100644
--- a/pkgs/by-name/mu/music-assistant/package.nix
+++ b/pkgs/by-name/mu/music-assistant/package.nix
@@ -270,6 +270,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
       "squeezelite"
       "tidal"
       "vban_receiver"
+      "wiim"
       "ytmusic"
     ]);
 
@@ -293,7 +294,6 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     "tests/providers/qqmusic"
     "tests/providers/siriusxm"
     "tests/providers/stream_limits"
-    "tests/providers/wiim"
     "tests/providers/yandex_music"
     "tests/providers/yandex_smarthome"
     "tests/providers/yandex_station"
diff --git a/pkgs/by-name/mu/music-assistant/providers.nix b/pkgs/by-name/mu/music-assistant/providers.nix
index 0e9f91067c7c..2af4a09dc4da 100644
--- a/pkgs/by-name/mu/music-assistant/providers.nix
+++ b/pkgs/by-name/mu/music-assistant/providers.nix
@@ -364,8 +364,9 @@
     ];
     wiim =
       ps: with ps; [
+        pywiim
         wiim
-      ]; # missing pywiim
+      ];
     wikipedia = ps: [
     ];
     yandex_music =
