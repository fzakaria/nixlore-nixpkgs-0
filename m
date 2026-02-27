From: "Felix Zieger" <67903933+felixzieger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haven: fix TOML parse error in .env.example
Date: Fri, 27 Feb 2026 11:32:45 +0000
Message-ID: <494695.patch.5e5e3fc00aa2@nixpkgs.nixlore.dev>
In-Reply-To: <494695@nixpkgs.nixlore.dev>
References: <494695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494695/commits/5e5e3fc00aa28a7a3e91a4e7803c93e3c22d61ef
X-GitHub-Login: felixzieger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream .env.example had an unquoted value `WOT_REFRESH_INTERVAL=24h`
which fails `builtins.fromTOML` parsing in the NixOS module. Pin to upstream
commit 1f81770 which quotes the value.

Also update GitHub owner from bitvora to barrydeen following the upstream
repository transfer.

Upstream fix: https://github.com/barrydeen/haven/commit/1f81770d3a79f8ebb2f037b37635ab66e02d13d8

Resolves #494493
---
 nixos/modules/services/web-apps/haven.nix |  8 ++++----
 pkgs/by-name/ha/haven/package.nix         | 12 ++++++------
 2 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/web-apps/haven.nix b/nixos/modules/services/web-apps/haven.nix
index 10ca23d895dd..8c9dc7af70e3 100644
--- a/nixos/modules/services/web-apps/haven.nix
+++ b/nixos/modules/services/web-apps/haven.nix
@@ -5,7 +5,7 @@
   ...
 }:
 let
-  # Load default values from package. See https://github.com/bitvora/haven/blob/master/.env.example
+  # Load default values from package. See https://github.com/barrydeen/haven/blob/master/.env.example
   defaultSettings = fromTOML (builtins.readFile "${cfg.package}/share/haven/.env.example");
 
   import_relays_file = "${pkgs.writeText "import_relays.json" (builtins.toJSON cfg.importRelays)}";
@@ -48,9 +48,9 @@ in
 
     settings = lib.mkOption {
       default = defaultSettings;
-      defaultText = "See <https://github.com/bitvora/haven/blob/master/.env.example>";
+      defaultText = "See <https://github.com/barrydeen/haven/blob/master/.env.example>";
       apply = lib.recursiveUpdate defaultSettings;
-      description = "See <https://github.com/bitvora/haven> for documentation.";
+      description = "See <https://github.com/barrydeen/haven> for documentation.";
       example = lib.literalExpression ''
         {
           RELAY_URL = "relay.example.com";
@@ -63,7 +63,7 @@ in
       type = lib.types.nullOr lib.types.path;
       default = null;
       description = ''
-        Path to a file containing sensitive environment variables. See <https://github.com/bitvora/haven> for documentation.
+        Path to a file containing sensitive environment variables. See <https://github.com/barrydeen/haven> for documentation.
         The file should contain environment-variable assignments like:
         S3_SECRET_KEY=mysecretkey
         S3_ACCESS_KEY_ID=myaccesskey
diff --git a/pkgs/by-name/ha/haven/package.nix b/pkgs/by-name/ha/haven/package.nix
index b454275d853e..89314ef29a7e 100644
--- a/pkgs/by-name/ha/haven/package.nix
+++ b/pkgs/by-name/ha/haven/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "haven";
-  version = "1.2.0";
+  version = "1.2.0-unstable-2026-02-27";
 
   src = fetchFromGitHub {
-    owner = "bitvora";
+    owner = "barrydeen";
     repo = "haven";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-1rGOZVzlzijyxqjAnp2uvxy9KPr3uuRD8+48x38lQwg=";
+    rev = "1f81770d3a79f8ebb2f037b37635ab66e02d13d8";
+    hash = "sha256-4N7erObBg613aDFHRmjNE25eyQBPsenSz3JkQbdcki0=";
   };
 
   vendorHash = "sha256-VXx6uoOUKk/BkjDS3Ykf/0Xc2mUPm8dgyRArIb2I8X4=";
@@ -25,8 +25,8 @@ buildGoModule (finalAttrs: {
 
   meta = {
     description = "High Availability Vault for Events on Nostr";
-    homepage = "https://github.com/bitvora/haven";
-    changelog = "https://github.com/bitvora/haven/releases/tag/v${finalAttrs.version}";
+    homepage = "https://github.com/barrydeen/haven";
+    changelog = "https://github.com/barrydeen/haven/releases";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ felixzieger ];
     mainProgram = "haven";
