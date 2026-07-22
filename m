From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.yoto_ha: drop
Date: Wed, 22 Jul 2026 00:25:28 +0000
Message-ID: <544388.patch.e720b740f4b1@nixpkgs.nixlore.dev>
In-Reply-To: <544388@nixpkgs.nixlore.dev>
References: <544388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544388/commits/e720b740f4b1cd1d96e64070c81ac8c9f78e8d18
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Home Assistant added a yoto integration in 2026.6.0.
---
 .../custom-components/yoto_ha/package.nix     | 31 -------------------
 1 file changed, 31 deletions(-)
 delete mode 100644 pkgs/servers/home-assistant/custom-components/yoto_ha/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/yoto_ha/package.nix b/pkgs/servers/home-assistant/custom-components/yoto_ha/package.nix
deleted file mode 100644
index 9aa56af0c638..000000000000
--- a/pkgs/servers/home-assistant/custom-components/yoto_ha/package.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildHomeAssistantComponent,
-  yoto-api,
-}:
-
-buildHomeAssistantComponent rec {
-  owner = "cdnninja";
-  domain = "yoto";
-  version = "3.2.1";
-
-  src = fetchFromGitHub {
-    owner = "cdnninja";
-    repo = "yoto_ha";
-    tag = "v${version}";
-    hash = "sha256-LaDjT28m5JHIDRcIx9bVy2PNlbEbDANGgdw8fnh+BRU=";
-  };
-
-  dependencies = [
-    yoto-api
-  ];
-
-  meta = {
-    changelog = "https://github.com/cdnninja/yoto_ha/releases/tag/${src.tag}";
-    description = "Home Assistant Integration for Yoto";
-    homepage = "https://github.com/cdnninja/yoto_ha";
-    maintainers = with lib.maintainers; [ seberm ];
-    license = lib.licenses.mit;
-  };
-}
