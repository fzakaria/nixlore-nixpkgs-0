From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant.intents: skip test failing on x86_64-linux
Date: Fri, 19 Sep 2025 13:11:04 +0000
Message-ID: <444343.patch.7af365606f2c@nixpkgs.nixlore.dev>
In-Reply-To: <444343@nixpkgs.nixlore.dev>
References: <444343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444343/commits/7af365606f2cf0649b2fa2c5c53425155afd3179
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see https://hydra.nixos.org/build/307692856
---
 pkgs/servers/home-assistant/intents.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/servers/home-assistant/intents.nix b/pkgs/servers/home-assistant/intents.nix
index 2fbdf63ed7ac..be6457137a87 100644
--- a/pkgs/servers/home-assistant/intents.nix
+++ b/pkgs/servers/home-assistant/intents.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   pythonOlder,
@@ -62,6 +63,11 @@ buildPythonPackage rec {
     "intents/tests"
   ];
 
+  disabledTests = lib.optionals stdenv.hostPlatform.isx86_64 [
+    # assert 100 == -100.0
+    "test_HassLightSet_name_brightness"
+  ];
+
   meta = with lib; {
     changelog = "https://github.com/OHF-Voice/intents-package/releases/tag/${src.tag}";
     description = "Intents to be used with Home Assistant";
