From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] nixos/image/repart: let image modules override the file name and image
Date: Mon, 02 Nov 2026 17:25:19 +0000
Message-ID: <582325.patch.7aa2f6734be9@nixpkgs.nixlore.dev>
In-Reply-To: <582325@nixpkgs.nixlore.dev>
References: <582325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582325/commits/7aa2f6734be93dc56344bd2a7dca6c71ba956c0d
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Modules that post-process the repart image, like the Amazon image, need
to set these.

Assisted-by: Claude:claude-opus-5-5
---
 nixos/modules/image/repart.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/image/repart.nix b/nixos/modules/image/repart.nix
index 64a031ab0532..e050b6acae5d 100644
--- a/nixos/modules/image/repart.nix
+++ b/nixos/modules/image/repart.nix
@@ -320,7 +320,7 @@ in
         version = config.image.repart.version;
         versionInfix = if version != null then "_${version}" else "";
       in
-      cfg.name + versionInfix;
+      lib.mkDefault (cfg.name + versionInfix);
     image.extension =
       let
         compressionSuffix =
@@ -333,7 +333,7 @@ in
             ."${cfg.compression.algorithm}";
 
       in
-      "raw" + compressionSuffix;
+      lib.mkDefault ("raw" + compressionSuffix);
 
     image.repart =
       let
@@ -442,7 +442,7 @@ in
         );
       };
 
-    system.build.image = cfg.image;
+    system.build.image = lib.mkDefault cfg.image;
   };
 
   meta.maintainers = with lib.maintainers; [
