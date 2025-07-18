From: "Janrupf" <business.janrupf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jetbrains.jdk: 21.0.6-b895.109 -> 21.0.7-1038.58
Date: Fri, 18 Jul 2025 05:12:06 +0000
Message-ID: <426285.patch.50fbd3334953@nixpkgs.nixlore.dev>
In-Reply-To: <426285@nixpkgs.nixlore.dev>
References: <426285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426285/commits/50fbd3334953a47b0bae0c9f88b98432c735fcfe
X-GitHub-Login: Janrupf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/jetbrains-jdk/default.nix       | 22 +++++++++++++------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/compilers/jetbrains-jdk/default.nix b/pkgs/development/compilers/jetbrains-jdk/default.nix
index 0aea0f094780..ea2796694d56 100644
--- a/pkgs/development/compilers/jetbrains-jdk/default.nix
+++ b/pkgs/development/compilers/jetbrains-jdk/default.nix
@@ -27,6 +27,8 @@
   wayland,
   udev,
   fontconfig,
+  shaderc,
+  vulkan-headers,
 }:
 
 assert debugBuild -> withJcef;
@@ -42,27 +44,27 @@ let
 in
 jdk.overrideAttrs (oldAttrs: rec {
   pname = "jetbrains-jdk" + lib.optionalString withJcef "-jcef";
-  javaVersion = "21.0.6";
-  build = "895.109";
+  javaVersion = "21.0.7";
+  build = "1038.58";
   # To get the new tag:
   # git clone https://github.com/jetbrains/jetbrainsruntime
   # cd jetbrainsruntime
-  # git checkout jbr-release-${javaVersion}b${build}
-  # git log --simplify-by-decoration --decorate=short --pretty=short | grep "jbr-" --color=never | cut -d "(" -f2 | cut -d ")" -f1 | awk '{print $2}' | sort -t "-" -k 2 -g | tail -n 1 | tr -d ","
-  openjdkTag = "jbr-21.0.6+7";
+  # git tag --points-at [revision]
+  # Look for the line that starts with jbr-
+  openjdkTag = "jbr-release-21.0.7b1038.58";
   version = "${javaVersion}-b${build}";
 
   src = fetchFromGitHub {
     owner = "JetBrains";
     repo = "JetBrainsRuntime";
     rev = "jb${version}";
-    hash = "sha256-Neh0PGer4JnNaForBKRlGPLft5cae5GktreyPRNjFCk=";
+    hash = "sha256-sGAMrE9gAt73jgLlNW8p5Lz37gFiK4ZvMQ8giE2Ia54=";
   };
 
   env = {
     BOOT_JDK = jdk.home;
     # run `git log -1 --pretty=%ct` in jdk repo for new value on update
-    SOURCE_DATE_EPOCH = 1726275531;
+    SOURCE_DATE_EPOCH = 1745907200;
   };
 
   patches = [ ];
@@ -170,9 +172,15 @@ jdk.overrideAttrs (oldAttrs: rec {
     autoconf
     unzip
     rsync
+    shaderc # glslc
   ]
   ++ oldAttrs.nativeBuildInputs;
 
+  buildInputs = [
+    vulkan-headers
+  ]
+  ++ oldAttrs.buildInputs or [ ];
+
   meta = with lib; {
     description = "OpenJDK fork to better support Jetbrains's products";
     longDescription = ''
