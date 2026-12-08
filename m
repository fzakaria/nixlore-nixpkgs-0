From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/16] home-assistant-custom-components.blitzortung: fix tests under home-assistant 2026.12
Date: Tue, 08 Dec 2026 00:27:10 +0000
Message-ID: <599026.patch.6f7a35e4482f@nixpkgs.nixlore.dev>
In-Reply-To: <599026@nixpkgs.nixlore.dev>
References: <599026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599026/commits/6f7a35e4482f4c6a47e16a324bf7b70c62a33405
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/blitzortung/package.nix          | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/servers/home-assistant/custom-components/blitzortung/package.nix b/pkgs/servers/home-assistant/custom-components/blitzortung/package.nix
index 431cf4b49c14..f0de754549a3 100644
--- a/pkgs/servers/home-assistant/custom-components/blitzortung/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/blitzortung/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildHomeAssistantComponent,
   fetchFromGitHub,
+  fetchpatch,
   home-assistant,
   paho-mqtt,
   pytest-homeassistant,
@@ -20,6 +21,15 @@ buildHomeAssistantComponent (finalAttrs: {
     hash = "sha256-EVERX+cdBN04K2lS04zAfoQz6mElQ1ObyMF9Mi/0d8c=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "fix-tests-with-homeassistant-2026.12.patch";
+      url = "https://github.com/mrk-its/homeassistant-blitzortung/commit/11819a1ab41c1e1bb58ca4a1f587d9d5ff1831b0.patch";
+      includes = [ "tests/test_repairs.py" ];
+      hash = "sha256-Y0wHil8OjCQxXPngoId2nzqMe+Oee2klnv9fBH4CY7U=";
+    })
+  ];
+
   dependencies = [
     paho-mqtt
   ];
