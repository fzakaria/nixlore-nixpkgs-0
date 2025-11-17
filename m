From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-component-tests: don't build on Hydra
Date: Mon, 17 Nov 2025 02:27:37 +0000
Message-ID: <462445.patch.8cf31de72155@nixpkgs.nixlore.dev>
In-Reply-To: <462445@nixpkgs.nixlore.dev>
References: <462445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462445/commits/8cf31de72155a7d316d964ff7ea06bb978d03d1c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/tests.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/tests.nix b/pkgs/servers/home-assistant/tests.nix
index 19d31b0c774a..aa2893478f0f 100644
--- a/pkgs/servers/home-assistant/tests.nix
+++ b/pkgs/servers/home-assistant/tests.nix
@@ -121,7 +121,7 @@ lib.listToAttrs (
     component:
     lib.nameValuePair component (
       home-assistant.overridePythonAttrs (old: {
-        pname = "homeassistant-test-${component}";
+        pname = "homeassistant-test-${component}-rebuild";
         pyproject = null;
         format = "other";
 
@@ -145,6 +145,10 @@ lib.listToAttrs (
           broken = lib.elem component [ ];
           # upstream only tests on Linux, so do we.
           platforms = lib.platforms.linux;
+          # There is no need for Hydra to build component tests since we notice
+          # any failures when updating Home Assistant. They are still built by
+          # nixpkgs-review.
+          hydraPlatforms = [ ];
         };
       })
     )
