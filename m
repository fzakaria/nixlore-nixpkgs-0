From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] buildHomeAssistantComponent: drop build phase
Date: Sun, 26 Oct 2025 22:52:58 +0000
Message-ID: <456026.patch.7f88a8b9efaf@nixpkgs.nixlore.dev>
In-Reply-To: <456026@nixpkgs.nixlore.dev>
References: <456026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456026/commits/7f88a8b9efaf0e08e63e3806b2b3f42fd83fde91
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change unbreaks the use of custom build hooks.
---
 .../servers/home-assistant/build-custom-component/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/servers/home-assistant/build-custom-component/default.nix b/pkgs/servers/home-assistant/build-custom-component/default.nix
index 58d1cc369bc2..9a49355b2320 100644
--- a/pkgs/servers/home-assistant/build-custom-component/default.nix
+++ b/pkgs/servers/home-assistant/build-custom-component/default.nix
@@ -22,10 +22,6 @@ home-assistant.python.pkgs.buildPythonPackage (
     pname = "${owner}/${domain}";
     inherit version format;
 
-    buildPhase = ''
-      true
-    '';
-
     installPhase = ''
       runHook preInstall
 
