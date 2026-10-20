From: "Sean Gilligan" <sean@msgilligan.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] secp256k1-jdk: disable Kotlin compiler daemon
Date: Tue, 20 Oct 2026 21:40:59 +0000
Message-ID: <576556.patch.4eb5256ea22c@nixpkgs.nixlore.dev>
In-Reply-To: <576556@nixpkgs.nixlore.dev>
References: <576556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576556/commits/4eb5256ea22c723ddfef76fabc59930aed4f195a
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/secp256k1-jdk/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/se/secp256k1-jdk/package.nix b/pkgs/by-name/se/secp256k1-jdk/package.nix
index 13324af60281..12568cc370bd 100644
--- a/pkgs/by-name/se/secp256k1-jdk/package.nix
+++ b/pkgs/by-name/se/secp256k1-jdk/package.nix
@@ -20,7 +20,8 @@ maven.buildMavenPackage (finalAttrs: {
   mvnJdk = jdk25;
   mvnGoal = "deploy"; # The secp256k1-jdk POM targets a `local-staging` repository using a file URL
   mvnOffline = false; # We need actions not allowed in Maven offline mode, but Nix sandboxing will still be enforced
-  mvnParameters = "-Drevision=${finalAttrs.version}"; # make snapshot builds reproducible
+  # make snapshot builds reproducible, disable Kotlin compiler daemon
+  mvnParameters = "-Drevision=${finalAttrs.version} -Dkotlin.compiler.daemon=false";
   mvnHash = "sha256-a62jDFapnYV/mguZ/5PDzI5Unz7BnuvieLmpsocYMO4=";
 
   strictDeps = true;
