From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] noctalia-greeter: Run versionCheckHook
Date: Fri, 04 Sep 2026 17:10:31 +0000
Message-ID: <559962.patch.5c56e091e08b@nixpkgs.nixlore.dev>
In-Reply-To: <559962@nixpkgs.nixlore.dev>
References: <559962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559962/commits/5c56e091e08b431896553ad7293d533d750ee711
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 83ba5b6ef04ad6e5bc296b39b1338f87d498d6d9)
---
 pkgs/by-name/no/noctalia-greeter/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/no/noctalia-greeter/package.nix b/pkgs/by-name/no/noctalia-greeter/package.nix
index f14e6dd0a0ac..f73d41f32551 100644
--- a/pkgs/by-name/no/noctalia-greeter/package.nix
+++ b/pkgs/by-name/no/noctalia-greeter/package.nix
@@ -25,6 +25,7 @@
   wayland-protocols,
   wlroots_0_20,
 
+  versionCheckHook,
   nix-update-script,
 }:
 
@@ -80,6 +81,12 @@ stdenv.mkDerivation (finalAttrs: {
     wlroots_0_20
   ];
 
+  doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+  versionCheckProgram = "${placeholder "out"}/bin/noctalia-greeter";
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
