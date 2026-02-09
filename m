From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] buildCrystalPackage: move env variable(s) into env for structuredAttrs
Date: Mon, 09 Feb 2026 21:40:29 +0000
Message-ID: <488868.patch.8908beaf744c@nixpkgs.nixlore.dev>
In-Reply-To: <488868@nixpkgs.nixlore.dev>
References: <488868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488868/commits/8908beaf744c2e4ac7eda1f2c182b931575faa09
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/crystal/build-package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/crystal/build-package.nix b/pkgs/development/compilers/crystal/build-package.nix
index 7914b7d7771e..f4044b6a7781 100644
--- a/pkgs/development/compilers/crystal/build-package.nix
+++ b/pkgs/development/compilers/crystal/build-package.nix
@@ -108,9 +108,11 @@ stdenv.mkDerivation (
         ++ [ "runHook postConfigure" ]
       ));
 
-    CRFLAGS = lib.concatStringsSep " " defaultOptions;
+    env = {
+      CRFLAGS = lib.concatStringsSep " " defaultOptions;
 
-    PREFIX = placeholder "out";
+      PREFIX = placeholder "out";
+    };
 
     inherit enableParallelBuilding;
     strictDeps = true;
