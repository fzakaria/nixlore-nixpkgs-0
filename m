From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] home-assistant-custom-components.auth-header: drop
Date: Sun, 26 Oct 2025 22:52:59 +0000
Message-ID: <456026.patch.c3208dd3f9ed@nixpkgs.nixlore.dev>
In-Reply-To: <456026@nixpkgs.nixlore.dev>
References: <456026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456026/commits/c3208dd3f9ed00642720f45299951a407195389c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package has been archived since now there are two working OIDC
components for Home Assistant.
---
 .../custom-components/auth-header/package.nix | 26 -------------------
 1 file changed, 26 deletions(-)
 delete mode 100644 pkgs/servers/home-assistant/custom-components/auth-header/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/auth-header/package.nix b/pkgs/servers/home-assistant/custom-components/auth-header/package.nix
deleted file mode 100644
index cf158a2231a5..000000000000
--- a/pkgs/servers/home-assistant/custom-components/auth-header/package.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  lib,
-  buildHomeAssistantComponent,
-  fetchFromGitHub,
-}:
-
-buildHomeAssistantComponent rec {
-  owner = "BeryJu";
-  domain = "auth_header";
-  version = "1.12";
-
-  src = fetchFromGitHub {
-    inherit owner;
-    repo = "hass-auth-header";
-    tag = "v${version}";
-    hash = "sha256-BPG/G6IM95g9ip2OsPmcAebi2ZvKHUpFzV4oquOFLPM=";
-  };
-
-  meta = with lib; {
-    changelog = "https://github.com/BeryJu/hass-auth-header/releases/tag/v${version}";
-    description = "Home Assistant custom component which allows you to delegate authentication to a reverse proxy";
-    homepage = "https://github.com/BeryJu/hass-auth-header";
-    maintainers = with maintainers; [ mjm ];
-    license = licenses.gpl3;
-  };
-}
