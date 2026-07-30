From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] music-assistant: update providers, run apple_music tests
Date: Thu, 30 Jul 2026 14:00:20 +0000
Message-ID: <547411.patch.e03b61bb0878@nixpkgs.nixlore.dev>
In-Reply-To: <547411@nixpkgs.nixlore.dev>
References: <547411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547411/commits/e03b61bb0878057e2e8911e2372c329e061c6ae8
X-GitHub-Login: bdim404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/music-assistant/package.nix   | 2 +-
 pkgs/by-name/mu/music-assistant/providers.nix | 6 ++++--
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
index e64a3e90098b..f588e525b18f 100644
--- a/pkgs/by-name/mu/music-assistant/package.nix
+++ b/pkgs/by-name/mu/music-assistant/package.nix
@@ -191,6 +191,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies
     ++ (lib.concatMap (provider: providerPackages.${provider} pythonPackages) [
       "acoustid_lookup"
+      "apple_music"
       "audible"
       "dlna"
       "fastmcp_server"
@@ -224,7 +225,6 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     # "OSError: [Errno 19] No such device"
     "tests/core/test_genres.py"
     # provider is missing dependencies
-    "tests/providers/apple_music"
     "tests/providers/bandcamp"
     "tests/providers/hue_entertainment"
     "tests/providers/kion_music"
diff --git a/pkgs/by-name/mu/music-assistant/providers.nix b/pkgs/by-name/mu/music-assistant/providers.nix
index fb0d34731dfc..568d6cb699f4 100644
--- a/pkgs/by-name/mu/music-assistant/providers.nix
+++ b/pkgs/by-name/mu/music-assistant/providers.nix
@@ -32,8 +32,10 @@
       ps: with ps; [
         alexapy
       ];
-    apple_music = ps: [
-    ]; # missing pywidevine
+    apple_music =
+      ps: with ps; [
+        pywidevine
+      ];
     ard_audiothek =
       ps: with ps; [
         gql
