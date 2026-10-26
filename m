From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] beamPackages.buildMix: replace castore bundle with cacert
Date: Mon, 26 Oct 2026 02:46:15 +0000
Message-ID: <579058.patch.14e3742e65c9@nixpkgs.nixlore.dev>
In-Reply-To: <579058@nixpkgs.nixlore.dev>
References: <579058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579058/commits/14e3742e65c9d0590cb523138f05687bd9f35c48
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: Claude Opus 5.5 low in claude-code/2.1.303
(cherry picked from commit 84a7dc6172941a72eb80a459e2fc32e68d011109)
---
 pkgs/development/beam-modules/build-mix.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
index 1994f89f3ef1..ca27c194c3ab 100644
--- a/pkgs/development/beam-modules/build-mix.nix
+++ b/pkgs/development/beam-modules/build-mix.nix
@@ -8,6 +8,7 @@
   mixCompileHook,
   mixAppConfigPatchHook,
 
+  cacert,
   lib,
   stdenv,
   writeText,
@@ -86,5 +87,10 @@ lib.extendMkDerivation {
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
