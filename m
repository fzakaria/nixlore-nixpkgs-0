From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 064/100] nixos/mediagoblin: fix package evaluation
Date: Sun, 06 Dec 2026 17:29:13 +0000
Message-ID: <598381.patch.4f1e00b684cb@nixpkgs.nixlore.dev>
In-Reply-To: <598381@nixpkgs.nixlore.dev>
References: <598381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598381/commits/4f1e00b684cbb632153638e6c7b496de0ea55782
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/mediagoblin.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/mediagoblin.nix b/nixos/modules/services/web-apps/mediagoblin.nix
index 934afe082dae..936c82890bec 100644
--- a/nixos/modules/services/web-apps/mediagoblin.nix
+++ b/nixos/modules/services/web-apps/mediagoblin.nix
@@ -53,9 +53,9 @@ let
       ]
     );
 
-  finalPackage = cfg.package.python.buildEnv.override {
+  finalPackage = cfg.package.pythonPackages.python.buildEnv.override {
     extraLibs =
-      with cfg.package.python.pkgs;
+      with cfg.package.pythonPackages;
       [
         (toPythonModule cfg.package)
       ]
