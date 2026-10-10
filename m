From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] box2d: Actually run the tests again
Date: Sat, 10 Oct 2026 20:05:23 +0000
Message-ID: <572585.patch.e19e18e59401@nixpkgs.nixlore.dev>
In-Reply-To: <572585@nixpkgs.nixlore.dev>
References: <572585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572585/commits/e19e18e59401c4e22286fe8280e46307950cd3d6
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- doCheck setting dropped during the 3.x bump, defaults is false
- cmake code doesn't use add_test(), so need to manually call the test binary
- hash results during UpdateFallingHinges are not the same across endiannesses, so restrict test running to little-endian
---
 pkgs/by-name/bo/box2d/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/bo/box2d/package.nix b/pkgs/by-name/bo/box2d/package.nix
index 881f29239669..7d3e5695043f 100644
--- a/pkgs/by-name/bo/box2d/package.nix
+++ b/pkgs/by-name/bo/box2d/package.nix
@@ -85,6 +85,19 @@ stdenv.mkDerivation (finalAttrs: {
     (cmakeBool "BOX2D_BUILD_UNIT_TESTS" finalAttrs.finalPackage.doCheck)
   ];
 
+  doCheck =
+    stdenv.buildPlatform.canExecute stdenv.hostPlatform
+    # b2Hash calls get struct reinterpreted as byte array for input, results not stable across endiannesses
+    && stdenv.hostPlatform.isLittleEndian;
+
+  checkPhase = ''
+    runHook preCheck
+
+    ./bin/test
+
+    runHook postCheck
+  '';
+
   passthru = {
     updateScript = nix-update-script { };
   };
