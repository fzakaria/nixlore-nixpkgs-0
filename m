From: "psmedianator" <292812452+psmedianator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/home-assistant: allow access to cec devices for hdmi_cec component
Date: Thu, 03 Sep 2026 01:18:28 +0000
Message-ID: <559344.patch.a973cc5a86c3@nixpkgs.nixlore.dev>
In-Reply-To: <559344@nixpkgs.nixlore.dev>
References: <559344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559344/commits/a973cc5a86c3bcb56a22024f6afb107433db2635
X-GitHub-Login: psmedianator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/home-automation/home-assistant.nix        | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
index 6cfa6a955b8a..173d50b76c66 100644
--- a/nixos/modules/services/home-automation/home-assistant.nix
+++ b/nixos/modules/services/home-automation/home-assistant.nix
@@ -283,6 +283,10 @@ let
     # Components that require access to input devices (/dev/input/*)
     "keyboard_remote"
   ];
+  componentsUsingCecDevices = [
+    # Components that require access to cec devices (/dev/cec*)
+    "hdmi_cec"
+  ];
 in
 {
   imports = [
@@ -1031,6 +1035,9 @@ in
             ]
             ++ optionals (any useComponent componentsUsingInputDevices) [
               "char-input rw"
+            ]
+            ++ optionals (any useComponent componentsUsingCecDevices) [
+              "char-cec rw"
             ];
           DevicePolicy = "closed";
           LockPersonality = true;
@@ -1082,6 +1089,9 @@ in
             ]
             ++ optionals (any useComponent componentsUsingInputDevices) [
               "input"
+            ]
+            ++ optionals (any useComponent componentsUsingCecDevices) [
+              "video"
             ];
           SystemCallArchitectures = "native";
           SystemCallFilter = [
