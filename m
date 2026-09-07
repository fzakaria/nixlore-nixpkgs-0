From: "DerGrumpf" <phil.keier@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pumpkin: 0.1.0-unstable-2026-07-25 -> 0.2.0+26.3-26.51
Date: Mon, 07 Sep 2026 18:09:31 +0000
Message-ID: <560973.patch.33e71f7cfb27@nixpkgs.nixlore.dev>
In-Reply-To: <560973@nixpkgs.nixlore.dev>
References: <560973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560973/commits/33e71f7cfb271194700f3582904bae4a9f12b68c
X-GitHub-Login: DerGrumpf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Pumpkin-MC/Pumpkin/releases/tag/0.2.0+26.3-26.51

Pin to the second upstream release instead of an unstable commit.
This also fixes whitelist enforcement, which was broken in the
previously packaged dev build.

Reduce peak memory usage of the build via thin LTO and 16 codegen
units, and skip the telemetry test that requires system CA
certificates, which are unavailable in the sandbox.
---
 pkgs/by-name/pu/pumpkin/package.nix | 24 ++++++++++++++++++------
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pu/pumpkin/package.nix b/pkgs/by-name/pu/pumpkin/package.nix
index ce0c0fae11a8..a4bb21fec88b 100644
--- a/pkgs/by-name/pu/pumpkin/package.nix
+++ b/pkgs/by-name/pu/pumpkin/package.nix
@@ -8,28 +8,40 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pumpkin";
-  version = "0.1.0-unstable-2026-07-25";
+  version = "0.2.0+26.3-26.51";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Pumpkin-MC";
     repo = "Pumpkin";
-    rev = "0dfaf5d213e9bc281defa8315945160eddbc7f47";
-    hash = "sha256-b2Ws2zUPouJWFDEeqr3zJ+l0G4BQNg+pYo21LBQDSzk=";
+    tag = "0.2.0+26.3-26.51";
+    hash = "sha256-hV4xWPvdd/vdNEfR6fw0J6jk4JtHIfjC7XtyOLIy8d8=";
     fetchSubmodules = true;
   };
 
-  cargoHash = "sha256-xLFfb6ufSw6M6GIMcfvGfVYwN8kccK4+ufwHjdrLJxI=";
-
+  cargoHash = "sha256-AgIPV5zexoA4OqTS4navDQM0U29Tg63JPnIjPrI4ssA=";
   cargoBuildFlags = [
     "--package"
     "pumpkin"
   ];
+  cargoTestFlags = [
+    "--"
+    # require network access / system CA certificates, fail in sandbox
+    "--skip=license_checker_offline_and_grace_period"
+    "--skip=telemetry::tests::telemetry_client_send_heartbeat_and_shutdown"
+  ];
 
   doCheck = true;
 
+  env = {
+    # reduce peak RAM usage during the build
+    CARGO_PROFILE_RELEASE_LTO = "thin";
+    # split codegen into more units (should reduce memory peak)
+    CARGO_PROFILE_RELEASE_CODEGEN_UNITS = "16";
+  };
+
   passthru = {
-    updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+    updateScript = nix-update-script { };
     tests = {
       nixos = nixosTests.pumpkin;
     };
