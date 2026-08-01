From: "Sean Gilligan" <sean@msgilligan.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] secp256k1-jdk: 0.3.1
Date: Sat, 01 Aug 2026 16:05:11 +0000
Message-ID: <548120.patch.f5b181e25a20@nixpkgs.nixlore.dev>
In-Reply-To: <548120@nixpkgs.nixlore.dev>
References: <548120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548120/commits/f5b181e25a205d168b2d0f88f2c21ff6d8b6e6f8
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/secp256k1-jdk/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/secp256k1-jdk/package.nix b/pkgs/by-name/se/secp256k1-jdk/package.nix
index 247d13ffd03f..1acb5d832481 100644
--- a/pkgs/by-name/se/secp256k1-jdk/package.nix
+++ b/pkgs/by-name/se/secp256k1-jdk/package.nix
@@ -7,20 +7,20 @@
 
 maven.buildMavenPackage (finalAttrs: {
   pname = "secp256k1-jdk";
-  version = "0.3";
+  version = "0.3.1";
 
   src = fetchFromGitHub {
     owner = "bitcoinj";
     repo = "secp256k1-jdk";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-kIWBgJ9OueNNDRKf1HHaxt6PFxK2iCuO0TFr8swbiL0=";
+    hash = "sha256-F2e4NDPEU7ZAu4+fvEd4BRbE2JwCvUiMeXHTMDXbIJE=";
   };
 
   mvnJdk = jdk25;
   mvnGoal = "deploy"; # The secp256k1-jdk POM targets a `local-staging` repository using a file URL
   mvnOffline = false; # We need actions not allowed in Maven offline mode, but Nix sandboxing will still be enforced
   mvnParameters = "-Drevision=${finalAttrs.version}"; # make snapshot builds reproducible
-  mvnHash = "sha256-87iDewdy/7lSyvROf1YyrsgvVUJtaivdHdSLig3Ea1Y=";
+  mvnHash = "sha256-a62jDFapnYV/mguZ/5PDzI5Unz7BnuvieLmpsocYMO4=";
 
   strictDeps = true;
   __structuredAttrs = true;
