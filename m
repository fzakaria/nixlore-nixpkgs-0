From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] litellm: add yzx9 to maintainers
Date: Thu, 15 Jan 2026 13:01:39 +0000
Message-ID: <480365.patch.4a1e48829065@nixpkgs.nixlore.dev>
In-Reply-To: <480365@nixpkgs.nixlore.dev>
References: <480365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480365/commits/4a1e488290650f9c63fef804e595f18cccde825d
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/litellm.nix             | 4 +++-
 nixos/tests/litellm.nix                             | 4 +++-
 pkgs/development/python-modules/litellm/default.nix | 5 ++++-
 3 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/misc/litellm.nix b/nixos/modules/services/misc/litellm.nix
index 63df4eb40fb0..67df2185d006 100644
--- a/nixos/modules/services/misc/litellm.nix
+++ b/nixos/modules/services/misc/litellm.nix
@@ -178,5 +178,7 @@ in
     networking.firewall = lib.mkIf cfg.openFirewall { allowedTCPPorts = [ cfg.port ]; };
   };
 
-  meta.maintainers = [ ];
+  meta.maintainers = with lib.maintainers; [
+    yzx9
+  ];
 }
diff --git a/nixos/tests/litellm.nix b/nixos/tests/litellm.nix
index f41ccebcb638..c803767a177a 100644
--- a/nixos/tests/litellm.nix
+++ b/nixos/tests/litellm.nix
@@ -22,6 +22,8 @@ in
   '';
 
   meta = {
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [
+      yzx9
+    ];
   };
 }
diff --git a/pkgs/development/python-modules/litellm/default.nix b/pkgs/development/python-modules/litellm/default.nix
index 741d39146501..bbfb5819def8 100644
--- a/pkgs/development/python-modules/litellm/default.nix
+++ b/pkgs/development/python-modules/litellm/default.nix
@@ -151,6 +151,9 @@ buildPythonPackage rec {
     homepage = "https://github.com/BerriAI/litellm";
     changelog = "https://github.com/BerriAI/litellm/releases/tag/${src.tag}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ happysalada ];
+    maintainers = with lib.maintainers; [
+      happysalada
+      yzx9
+    ];
   };
 }
