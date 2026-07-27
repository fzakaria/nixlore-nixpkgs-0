From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] quartus-prime-lite: use finalAttrs pattern for buildFHSEnv
Date: Mon, 27 Jul 2026 14:35:08 +0000
Message-ID: <546323.patch.15b52c4fc29d@nixpkgs.nixlore.dev>
In-Reply-To: <546323@nixpkgs.nixlore.dev>
References: <546323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546323/commits/15b52c4fc29dd14f756676cfc5e27749f3c0f27c
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quartus-prime-lite/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/qu/quartus-prime-lite/package.nix b/pkgs/by-name/qu/quartus-prime-lite/package.nix
index 9f7bd36a9458..070536c16f0a 100644
--- a/pkgs/by-name/qu/quartus-prime-lite/package.nix
+++ b/pkgs/by-name/qu/quartus-prime-lite/package.nix
@@ -6,7 +6,6 @@
   runtimeShell,
   runCommand,
   unstick,
-  quartus-prime-lite,
   libfaketime,
   pkgsi686Linux,
   withQuesta ? true,
@@ -33,7 +32,7 @@ let
   };
 in
 # I think questa_fse/linux/vlm checksums itself, so use FHSUserEnv instead of `patchelf`
-buildFHSEnv rec {
+buildFHSEnv (finalAttrs: {
   pname = "quartus-prime-lite"; # wrapped
   inherit (unwrapped) version;
 
@@ -183,7 +182,7 @@ buildFHSEnv rec {
       buildSof =
         runCommand "quartus-prime-lite-test-build-sof"
           {
-            nativeBuildInputs = [ quartus-prime-lite ];
+            nativeBuildInputs = [ finalAttrs.finalPackage ];
             env.NIXPKGS_QUARTUS_REPRODUCIBLE_BUILD = "1";
           }
           ''
@@ -220,11 +219,11 @@ buildFHSEnv rec {
             env.NIXPKGS_QUARTUS_REPRODUCIBLE_BUILD = "1";
           }
           ''
-            "${quartus-prime-lite}/bin/vlog" "${quartus-prime-lite.unwrapped}/questa_fse/intel/verilog/src/arriav_atoms_ncrypt.v"
+            "${finalAttrs.finalPackage}/bin/vlog" "${finalAttrs.passthru.unwrapped}/questa_fse/intel/verilog/src/arriav_atoms_ncrypt.v"
             touch "$out"
           '';
     };
   };
 
   inherit (unwrapped) meta;
-}
+})
