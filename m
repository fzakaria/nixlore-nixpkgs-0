From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jre_minimal: enable structuredAttrs
Date: Fri, 04 Dec 2026 21:40:04 +0000
Message-ID: <597675.patch.0910e38b8bcd@nixpkgs.nixlore.dev>
In-Reply-To: <597675@nixpkgs.nixlore.dev>
References: <597675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597675/commits/0910e38b8bcd5a2ba028e89fa877d622b1b5d3ba
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/openjdk/jre.nix |  2 ++
 pkgs/top-level/all-packages.nix            | 12 ++++--------
 2 files changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/compilers/openjdk/jre.nix b/pkgs/development/compilers/openjdk/jre.nix
index 9e9498f4d6dc..512b78d29b32 100644
--- a/pkgs/development/compilers/openjdk/jre.nix
+++ b/pkgs/development/compilers/openjdk/jre.nix
@@ -11,6 +11,8 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "${jdk.pname}-minimal-jre";
   version = jdk.version;
 
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ jdkOnBuild ];
   buildInputs = [ jdk ];
   strictDeps = true;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c5f0b765b809..cd16feaf2034 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3468,14 +3468,10 @@ with pkgs;
         jdk = jdk25;
         jdkOnBuild = buildPackages.jdk25;
       };
-      jre27_minimal =
-        (callPackage ../development/compilers/openjdk/jre.nix {
-          jdk = jdk27;
-          jdkOnBuild = buildPackages.jdk27;
-        }).overrideAttrs
-          {
-            __structuredAttrs = true;
-          };
+      jre27_minimal = callPackage ../development/compilers/openjdk/jre.nix {
+        jdk = jdk27;
+        jdkOnBuild = buildPackages.jdk27;
+      };
       jre_minimal = callPackage ../development/compilers/openjdk/jre.nix {
         jdkOnBuild = buildPackages.jdk;
       };
