From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] beamPackages.buildMix: replace castore bundle with cacert
Date: Wed, 21 Oct 2026 02:41:38 +0000
Message-ID: <576652.patch.84a7dc617294@nixpkgs.nixlore.dev>
In-Reply-To: <576652@nixpkgs.nixlore.dev>
References: <576652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576652/commits/84a7dc6172941a72eb80a459e2fc32e68d011109
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: Claude Opus 5.5 low in claude-code/2.1.303
---
 pkgs/development/beam-modules/build-mix.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
index a159f1881807..a4bf7a7a3203 100644
--- a/pkgs/development/beam-modules/build-mix.nix
+++ b/pkgs/development/beam-modules/build-mix.nix
@@ -8,6 +8,7 @@
   mixCompileHook,
   mixAppConfigPatchHook,
 
+  cacert,
   lib,
   stdenv,
   writeText,
@@ -90,5 +91,10 @@ lib.extendMkDerivation {
       passthru = (args.passthru or { }) // {
         inherit beamDeps;
       };
+    }
+    // lib.optionalAttrs (args.name == "castore") {
+      postPatch = (args.postPatch or "") + ''
+        cp ${cacert}/etc/ssl/certs/ca-bundle.crt priv/cacerts.pem
+      '';
     };
 }
