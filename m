From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] beamPackages.livebook: 0.19.9 -> 0.19.10
Date: Fri, 30 Oct 2026 19:50:38 +0000
Message-ID: <581107.patch.f7b2a506c2bb@nixpkgs.nixlore.dev>
In-Reply-To: <581107@nixpkgs.nixlore.dev>
References: <581107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581107/commits/f7b2a506c2bb5f5af050b16f18a5212c317194c2
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/livebook-dev/livebook/releases/tag/v0.19.10
---
 pkgs/development/beam-modules/livebook/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/beam-modules/livebook/default.nix b/pkgs/development/beam-modules/livebook/default.nix
index 4865b39d2376..a30ca12ecd2a 100644
--- a/pkgs/development/beam-modules/livebook/default.nix
+++ b/pkgs/development/beam-modules/livebook/default.nix
@@ -15,7 +15,7 @@
 
 beamPackages.mixRelease (finalAttrs: {
   pname = "livebook";
-  version = "0.19.9";
+  version = "0.19.10";
 
   buildInputs = [ beamPackages.erlang ];
 
@@ -29,7 +29,7 @@ beamPackages.mixRelease (finalAttrs: {
     owner = "livebook-dev";
     repo = "livebook";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VpYxsbfQl5sS4G1iqD/gkEohqlwiFi/Wyj8kiG0Pc4I=";
+    hash = "sha256-05h6LgVDXdWlxuJdLiKSYiY345qWyj4cLN0apU7Vbh0=";
   };
 
   mixFodDeps = beamPackages.fetchMixDeps {
@@ -69,7 +69,7 @@ beamPackages.mixRelease (finalAttrs: {
     '';
     outputHashMode = "recursive";
     outputHashAlgo = "sha256";
-    outputHash = "sha256-XtEkedj5QJh1tveKKd5sh4xcC6Gol1DUweQKEw1jLgU=";
+    outputHash = "sha256-EQ4Yzs82wJEaDHoC/LExqTe36VQ4OjtdleKe6WM1aFw=";
   };
 
   postPatch = ''
@@ -115,7 +115,7 @@ beamPackages.mixRelease (finalAttrs: {
   doInstallCheck = true;
 
   passthru = {
-    updateScript = nix-update-script { };
+    updateScript = nix-update-script { extraArgs = [ "--subpackage=node_modules" ]; };
     tests = {
       livebook-service = nixosTests.livebook-service;
     };
