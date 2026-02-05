From: "Stefan Siegel" <ssiegel@sdas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kluctl: build with webui
Date: Thu, 05 Feb 2026 22:32:08 +0000
Message-ID: <487449.patch.8c76463804da@nixpkgs.nixlore.dev>
In-Reply-To: <487449@nixpkgs.nixlore.dev>
References: <487449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487449/commits/8c76463804dab5aaf1b56c67236f3bbfd6220527
X-GitHub-Login: ssiegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kl/kluctl/package.nix | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/pkgs/by-name/kl/kluctl/package.nix b/pkgs/by-name/kl/kluctl/package.nix
index 4f901e00ba24..dbd3f8ffe8a9 100644
--- a/pkgs/by-name/kl/kluctl/package.nix
+++ b/pkgs/by-name/kl/kluctl/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   buildGoModule,
+  buildNpmPackage,
   buildPackages,
   fetchFromGitHub,
   installShellFiles,
@@ -44,6 +45,29 @@ buildGoModule (finalAttrs: {
     version = "v${finalAttrs.version}";
   };
 
+  preBuild =
+    let
+      webui = buildNpmPackage {
+        pname = "kluctl-webui";
+        inherit (finalAttrs) version src;
+
+        sourceRoot = "source/pkg/webui/ui";
+
+        npmDepsHash = "sha256-e5Ic3W1UPQn/2ggaYez7G7exXNZA6BobP4BTM6B6rlI=";
+
+        npmBuildScript = "build";
+
+        installPhase = ''
+          mkdir -p $out
+          cp -r build $out/
+        '';
+      };
+    in
+    ''
+      rm -rf pkg/webui/ui/build
+      cp -r ${webui}/build pkg/webui/ui/build
+    '';
+
   postInstall =
     let
       emulator = stdenv.hostPlatform.emulator buildPackages;
