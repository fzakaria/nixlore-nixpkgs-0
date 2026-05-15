From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hddfancontrol: 2.0.6 -> 2.1.1
Date: Fri, 15 May 2026 18:13:24 +0000
Message-ID: <520578.patch.90738f672c5d@nixpkgs.nixlore.dev>
In-Reply-To: <520578@nixpkgs.nixlore.dev>
References: <520578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520578/commits/90738f672c5d459c1238e56308ac83b900531fc5
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hddfancontrol/package.nix | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/hd/hddfancontrol/package.nix b/pkgs/by-name/hd/hddfancontrol/package.nix
index b00524358deb..3912c9d953fc 100644
--- a/pkgs/by-name/hd/hddfancontrol/package.nix
+++ b/pkgs/by-name/hd/hddfancontrol/package.nix
@@ -11,16 +11,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hddfancontrol";
-  version = "2.0.6";
+  version = "2.1.1";
 
   src = fetchFromGitHub {
     owner = "desbma";
     repo = "hddfancontrol";
     tag = finalAttrs.version;
-    hash = "sha256-VnHXRheqh+NwbFBWsX9XUbRuto7weyX7aHZ+BDi2Vns=";
+    hash = "sha256-Fqkx2pO97RCFa1vFTCuMsO+WVs/2WGLsHwyKcuEnq5I=";
   };
 
-  cargoHash = "sha256-lm4ARffPOYCewNyREb1PQ8M5icqh8c+z6ZNXZKpBlRE=";
+  cargoHash = "sha256-8NNFL5aeQjdXP/qw9yxL2fFOJaLUVM2GJ0YSW5OuR4A=";
 
   nativeBuildInputs = [
     makeWrapper
@@ -28,8 +28,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   postBuild = ''
-    mkdir -p target/man
-    cargo run --features gen-man-pages -- target/man
+    mkdir -p target/man target/shell-completions
+    cargo run --features generate-extras -- gen-man-pages target/man
+    cargo run --features generate-extras -- gen-shell-completions target/shell-completions
   '';
 
   postInstall = ''
@@ -38,8 +39,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace-fail /usr/bin/hddfancontrol $out/bin/hddfancontrol
     sed -i -e '/EnvironmentFile=.*/d' $out/etc/systemd/system/hddfancontrol.service
 
-    cd target/man
-    installManPage hddfancontrol-daemon.1 hddfancontrol-pwm-test.1 hddfancontrol.1
+    installManPage target/man/*.1
+
+    installShellCompletion --cmd hddfancontrol \
+      --bash target/shell-completions/hddfancontrol.bash \
+      --fish target/shell-completions/hddfancontrol.fish \
+      --zsh target/shell-completions/_hddfancontrol
   '';
 
   postFixup = ''
