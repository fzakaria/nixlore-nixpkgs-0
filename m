From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.locust: 2.46.3 -> 2.47.0
Date: Wed, 04 Nov 2026 07:43:32 +0000
Message-ID: <583033.patch.12708e5d55ea@nixpkgs.nixlore.dev>
In-Reply-To: <583033@nixpkgs.nixlore.dev>
References: <583033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583033/commits/12708e5d55ead60a73a310b62f440e31b5ba909c
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2.47.0 includes the fix for CVE-2026-111883.

Changelog:
https://github.com/locustio/locust/releases/tag/2.47.0
https://github.com/locustio/locust/releases/tag/2.46.7
https://github.com/locustio/locust/releases/tag/2.46.6
https://github.com/locustio/locust/releases/tag/2.46.5
https://github.com/locustio/locust/releases/tag/2.46.4
---
 pkgs/development/python-modules/locust/default.nix | 4 ++--
 pkgs/development/python-modules/locust/webui.nix   | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/locust/default.nix b/pkgs/development/python-modules/locust/default.nix
index a55b41811bd2..9007951e06a3 100644
--- a/pkgs/development/python-modules/locust/default.nix
+++ b/pkgs/development/python-modules/locust/default.nix
@@ -30,14 +30,14 @@
 
 buildPythonPackage rec {
   pname = "locust";
-  version = "2.46.3";
+  version = "2.47.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "locustio";
     repo = "locust";
     tag = version;
-    hash = "sha256-IFKphE/RuGXsCmddXNppnHzayTSETaFLrOm26+6tyBI=";
+    hash = "sha256-lK2roAp5nfYtK4r7PuBialpekzf2vp5qMa+25Lh7L50=";
 
     # Remove after upstream updates to Yarn 4.15
     # https://github.com/locustio/locust/blob/master/locust/webui/package.json#L89
diff --git a/pkgs/development/python-modules/locust/webui.nix b/pkgs/development/python-modules/locust/webui.nix
index cdb28354e674..bf34429a198f 100644
--- a/pkgs/development/python-modules/locust/webui.nix
+++ b/pkgs/development/python-modules/locust/webui.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation (finalAttrs: {
   missingHashes = ./missing-hashes.json;
   yarnOfflineCache = yarn-berry.fetchYarnBerryDeps {
     inherit (finalAttrs) src missingHashes;
-    hash = "sha256-fjvgnXKenRxML1JkpxYIOnVuNZ7BpU9L/XgblcQV0vA=";
+    hash = "sha256-68qt7SLeY2r5s1LnNqYCR56KjdH4Y93T+NlTet7oMR8=";
   };
 
   nativeBuildInputs = [
