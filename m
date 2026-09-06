From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/32] home-assistant.tests.components: don't run pytest with -vvv
Date: Sun, 06 Sep 2026 01:29:02 +0000
Message-ID: <560380.patch.c51a262fc1d1@nixpkgs.nixlore.dev>
In-Reply-To: <560380@nixpkgs.nixlore.dev>
References: <560380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560380/commits/c51a262fc1d19c73ad1dab03f50cb93399e27666
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doing so breaks home-assistant.tests.components.{cloud,homeassistant}.
---
 pkgs/servers/home-assistant/tests.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/tests.nix b/pkgs/servers/home-assistant/tests.nix
index 59ec9c9e28b4..29dc31cf1f0f 100644
--- a/pkgs/servers/home-assistant/tests.nix
+++ b/pkgs/servers/home-assistant/tests.nix
@@ -178,8 +178,6 @@ lib.genAttrs home-assistant.supportedComponentsWithTests (
 
     enabledTestPaths = [ "tests/components/${component}" ];
 
-    pytestFlags = [ "-vvv" ];
-
     meta = old.meta // {
       broken = lib.elem component [ ];
       # upstream only tests on Linux, so do we.
