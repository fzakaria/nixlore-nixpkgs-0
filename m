From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] home-assistant-custom-components.pi-hole-v6: restrict updates to release versions
Date: Thu, 29 Oct 2026 15:34:42 +0000
Message-ID: <580558.patch.f74547a8782c@nixpkgs.nixlore.dev>
In-Reply-To: <580558@nixpkgs.nixlore.dev>
References: <580558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580558/commits/f74547a8782cedb31f78302f660e85239a1f8f70
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/pi-hole-v6/package.nix  | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/servers/home-assistant/custom-components/pi-hole-v6/package.nix b/pkgs/servers/home-assistant/custom-components/pi-hole-v6/package.nix
index a2bd4cee9610..d21292e6ab8a 100644
--- a/pkgs/servers/home-assistant/custom-components/pi-hole-v6/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/pi-hole-v6/package.nix
@@ -2,6 +2,7 @@
   lib,
   fetchFromGitHub,
   buildHomeAssistantComponent,
+  nix-update-script,
 }:
 
 buildHomeAssistantComponent rec {
@@ -19,6 +20,10 @@ buildHomeAssistantComponent rec {
   # has no tests
   doCheck = false;
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=^v([0-9]+\\.[0-9]+\\.[0-9]+)$" ];
+  };
+
   meta = {
     changelog = "https://github.com/bastgau/ha-pi-hole-v6/releases/tag/${src.tag}";
     description = "Pi-hole V6 Integration for Home Assistant";
