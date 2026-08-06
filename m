From: "zimward" <zimward@zimward.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] autopush-rs: 1.82.3 -> 1.83.1; add auth_key to align with upstream requirements
Date: Thu, 06 Aug 2026 10:09:18 +0000
Message-ID: <549830.patch.90e9c58c9341@nixpkgs.nixlore.dev>
In-Reply-To: <549830@nixpkgs.nixlore.dev>
References: <549830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549830/commits/90e9c58c9341407fcf037a35dccb226c9e72933a
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/autopush-rs.nix             | 1 +
 pkgs/by-name/au/autopush-rs/package.nix | 6 +++---
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/autopush-rs.nix b/nixos/tests/autopush-rs.nix
index e1075bd3d17f..a77702ff3505 100644
--- a/nixos/tests/autopush-rs.nix
+++ b/nixos/tests/autopush-rs.nix
@@ -33,6 +33,7 @@
           autoendpoint.settings = {
             #do not use this key in production!!!
             crypto_key = "[fZQX8jgdESUYFTYfWw3Dv5RRMuwYJPPaaPcbUgHM69Q=]";
+            auth_keys = "[fZQX8jgdESUYFTYfWw3Dv5RRMuwYJPPaaPcbUgHM69Q=]";
             db_dsn = "redis://localhost:${toString config.services.redis.servers.autopush-rs.port}";
             port = 8080;
           };
diff --git a/pkgs/by-name/au/autopush-rs/package.nix b/pkgs/by-name/au/autopush-rs/package.nix
index 0df14e4c5ad0..9050d1c6c9ed 100644
--- a/pkgs/by-name/au/autopush-rs/package.nix
+++ b/pkgs/by-name/au/autopush-rs/package.nix
@@ -47,7 +47,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "autopush";
-  version = "1.82.3";
+  version = "1.83.1";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -61,10 +61,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "mozilla-services";
     repo = "autopush-rs";
     tag = finalAttrs.version;
-    hash = "sha256-lUmwy5ncMDp4wVP8cwvYV6/QBOPL3NUtlWbxMW1p5bc=";
+    hash = "sha256-T1FLDDAIU+YEdDRY11XzUvxKQS3ETqufDC7B4U5vyFk=";
   };
 
-  cargoHash = "sha256-b61aBbc1DdsT9UeUdbCz4xUHnvj9ans7O0fH3DizFl0=";
+  cargoHash = "sha256-a413jA5s6EcjwF6Jxf8Mnqxv4ULVwXRzpUTnLv2CkCg=";
 
   nativeBuildInputs = [
     pkg-config
