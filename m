From: "yunfachi" <yunfachi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/48] nixos/modules/misc/nixpkgs: refactor pkgsType
Date: Tue, 30 Sep 2025 17:03:02 +0000
Message-ID: <447536.patch.3a9a7303d921@nixpkgs.nixlore.dev>
In-Reply-To: <447536@nixpkgs.nixlore.dev>
References: <447536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447536/commits/3a9a7303d9210353d4e366a923232362cae25abb
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/nixpkgs.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
index 07845a4ece8e..b56f48c22c92 100644
--- a/nixos/modules/misc/nixpkgs.nix
+++ b/nixos/modules/misc/nixpkgs.nix
@@ -51,11 +51,13 @@ let
     merge = lib.mergeOneOption;
   };
 
-  pkgsType = lib.types.pkgs // {
-    # This type is only used by itself, so let's elaborate the description a bit
-    # for the purpose of documentation.
-    description = "An evaluation of Nixpkgs; the top level attribute set of packages";
-  };
+  pkgsType = lib.types.pkgs.extend (
+    final: prev: {
+      # This type is only used by itself, so let's elaborate the description a bit
+      # for the purpose of documentation.
+      description = "An evaluation of Nixpkgs; the top level attribute set of packages";
+    }
+  );
 
   hasBuildPlatform = opt.buildPlatform.highestPrio < (lib.mkOptionDefault { }).priority;
   hasHostPlatform = opt.hostPlatform.isDefined;
