From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: regenerate component-packages.nix
Date: Sat, 21 Feb 2026 07:51:07 +0000
Message-ID: <492690.patch.31a71606afc9@nixpkgs.nixlore.dev>
In-Reply-To: <492690@nixpkgs.nixlore.dev>
References: <492690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492690/commits/31a71606afc9c6838d0333a438a2026e4a6f204f
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 pkgs/servers/home-assistant/tests.nix              | 1 +
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index d051dfb6d3d3..d48e2b5ab5ca 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -1797,7 +1797,8 @@
       ];
     "fish_audio" =
       ps: with ps; [
-      ]; # missing inputs: fish-audio-sdk
+        fish-audio-sdk
+      ];
     "fitbit" =
       ps: with ps; [
         fitbit
@@ -7414,6 +7415,7 @@
     "firefly_iii"
     "fireservicerota"
     "firmata"
+    "fish_audio"
     "fitbit"
     "fivem"
     "fjaraskupan"
diff --git a/pkgs/servers/home-assistant/tests.nix b/pkgs/servers/home-assistant/tests.nix
index a6248758b42e..1e12fb4de4fd 100644
--- a/pkgs/servers/home-assistant/tests.nix
+++ b/pkgs/servers/home-assistant/tests.nix
@@ -41,6 +41,7 @@ let
     environment_canada = getComponentDeps "camera";
     esphome = getComponentDeps "camera";
     fan = getComponentDeps "conversation";
+    fish_audio = getComponentDeps "tts";
     foscam = getComponentDeps "camera";
     freebox = getComponentDeps "camera";
     fully_kiosk = getComponentDeps "camera";
