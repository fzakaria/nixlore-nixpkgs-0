From: "Santhosh Raju" <santhosh.raju@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yopass: 16.0.1 -> 16.2.0
Date: Sun, 22 Nov 2026 15:15:41 +0000
Message-ID: <591761.patch.27c1feb48599@nixpkgs.nixlore.dev>
In-Reply-To: <591761@nixpkgs.nixlore.dev>
References: <591761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591761/commits/27c1feb485993c1ba5a329cf2c37a1be7c52ff4e
X-GitHub-Login: fraggerfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/jhaals/yopass/releases/tag/16.2.0

Upstream release notes, Security section:
"Recipients refuse expensive sender-chosen key derivation. [...]
Decryption now refuses messages with more than 16 Argon2 passes,
parallelism above 16 or more than 8 password key packets, before any
key is derived. [...] See GHSA-4v9j-h5v5-4vjw."

Assisted-by: Claude Code (Claude Fable 5.1)
---
 pkgs/by-name/yo/yopass/package.nix | 6 +++---
 pkgs/by-name/yo/yopass/website.nix | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/yo/yopass/package.nix b/pkgs/by-name/yo/yopass/package.nix
index b477322d8a6f..24b530c670ce 100644
--- a/pkgs/by-name/yo/yopass/package.nix
+++ b/pkgs/by-name/yo/yopass/package.nix
@@ -7,12 +7,12 @@
   nixosTests,
 }:
 let
-  version = "16.0.1";
+  version = "16.2.0";
   src = fetchFromGitHub {
     owner = "jhaals";
     repo = "yopass";
     tag = version;
-    hash = "sha256-wnVoEOfx2OKkkm3FAZEIntt2xq0Kqi4RhCjLjeeHsFM=";
+    hash = "sha256-gdX3jhaOi+DwA2sI7jB19a+NBtRAjC7uDvAb5Li/aNI=";
   };
 
   website = callPackage ./website.nix { inherit src version; };
@@ -27,7 +27,7 @@ buildGoLatestModule (finalAttrs: {
   # refuses to run in workspace mode.
   env.GOWORK = "off";
 
-  vendorHash = "sha256-FwKL2yQ62wZnDouQv3xt4cRi4rf+42SMSzXbm/T52+k=";
+  vendorHash = "sha256-7cN47LWlGHSAnhK31O3V9ryetcWczG/fyUVANdhG5VY=";
 
   nativeBuildInputs = [ makeBinaryWrapper ];
 
diff --git a/pkgs/by-name/yo/yopass/website.nix b/pkgs/by-name/yo/yopass/website.nix
index dcb86bf21f6e..60b1e08c3890 100644
--- a/pkgs/by-name/yo/yopass/website.nix
+++ b/pkgs/by-name/yo/yopass/website.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = "${finalAttrs.src}/yarn.lock";
-    hash = "sha256-pu/XLl7xgpVPWTqPB6Fkr6GZhbtQZjCQ1xccCgFmIRo=";
+    hash = "sha256-vUcCKdySGoHqf5khSUGP/jN0YPmPwRg9EOJa77dk1L0=";
   };
 
   nativeBuildInputs = [
