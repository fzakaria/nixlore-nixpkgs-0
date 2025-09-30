From: "yunfachi" <yunfachi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/48] nixos/modules/services/backup/znapzend: refactor mbufferSizeType
Date: Tue, 30 Sep 2025 17:03:03 +0000
Message-ID: <447536.patch.9d827f3dcd6f@nixpkgs.nixlore.dev>
In-Reply-To: <447536@nixpkgs.nixlore.dev>
References: <447536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447536/commits/9d827f3dcd6f410fc5b0fef8f8d727d5e7688e37
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/znapzend.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/backup/znapzend.nix b/nixos/modules/services/backup/znapzend.nix
index 4deb34e50ec5..3d04050ca577 100644
--- a/nixos/modules/services/backup/znapzend.nix
+++ b/nixos/modules/services/backup/znapzend.nix
@@ -30,10 +30,12 @@ let
   planExample = "1h=>10min,1d=>1h,1w=>1d,1m=>1w,1y=>1m";
 
   # A type for a string of the form number{b|k|M|G}
-  mbufferSizeType = lib.types.str // {
-    check = x: lib.types.str.check x && builtins.isList (builtins.match "^[0-9]+[bkMG]$" x);
-    description = "string of the form number{b|k|M|G}";
-  };
+  mbufferSizeType = lib.types.str.extend (
+    final: prev: {
+      check = x: prev.check x && builtins.isList (builtins.match "^[0-9]+[bkMG]$" x);
+      description = "string of the form number{b|k|M|G}";
+    }
+  );
 
   enabledFeatures = lib.concatLists (
     lib.mapAttrsToList (name: enabled: lib.optional enabled name) cfg.features
