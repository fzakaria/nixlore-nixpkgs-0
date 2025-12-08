From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/mopidy: update module
Date: Mon, 08 Dec 2025 11:55:51 +0000
Message-ID: <468955.patch.128bbe2aa03b@nixpkgs.nixlore.dev>
In-Reply-To: <468955@nixpkgs.nixlore.dev>
References: <468955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468955/commits/128bbe2aa03b3b27271945c706dae35bea5347bd
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/mopidy.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/audio/mopidy.nix b/nixos/modules/services/audio/mopidy.nix
index 1ec1950a0970..d20740a567f0 100644
--- a/nixos/modules/services/audio/mopidy.nix
+++ b/nixos/modules/services/audio/mopidy.nix
@@ -17,11 +17,11 @@ let
     name = "mopidy-with-extensions-${pkgs.mopidy.version}";
     ignoreCollisions = true;
     paths = lib.closePropagation cfg.extensionPackages;
-    pathsToLink = [ "/${pkgs.mopidyPackages.python.sitePackages}" ];
+    pathsToLink = [ "/${pkgs.mopidy.python.sitePackages}" ];
     nativeBuildInputs = [ pkgs.makeWrapper ];
     postBuild = ''
       makeWrapper ${lib.getExe pkgs.mopidy} $out/bin/mopidy \
-        --prefix PYTHONPATH : $out/${pkgs.mopidyPackages.python.sitePackages}
+        --prefix PYTHONPATH : $out/${pkgs.mopidy.python.sitePackages}
     '';
   };
 in
@@ -47,7 +47,7 @@ in
       extensionPackages = lib.mkOption {
         default = [ ];
         type = lib.types.listOf lib.types.package;
-        example = lib.literalExpression "[ pkgs.mopidy-spotify ]";
+        example = lib.literalExpression "[ pkgs.mopidy.extensions.mopidy-spotify ]";
         description = ''
           Mopidy extensions that should be loaded by the service.
         '';
