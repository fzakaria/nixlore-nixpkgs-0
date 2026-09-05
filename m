From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fastcrw: compile tests in debug mode
Date: Sat, 05 Sep 2026 06:00:01 +0000
Message-ID: <560122.patch.61c32ccdae66@nixpkgs.nixlore.dev>
In-Reply-To: <560122@nixpkgs.nixlore.dev>
References: <560122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560122/commits/61c32ccdae66e3dbb70529da05d629a5e378f2c3
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fastcrw/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/fa/fastcrw/package.nix b/pkgs/by-name/fa/fastcrw/package.nix
index c66b201f0e0c..9a89651457bb 100644
--- a/pkgs/by-name/fa/fastcrw/package.nix
+++ b/pkgs/by-name/fa/fastcrw/package.nix
@@ -36,6 +36,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoTestFlags = [ "--no-fail-fast" ];
 
+  # Optimizing test binaries with fat LTO takes over 100 minutes on Hydra,
+  # while the tests themselves finish in about two minutes.
+  checkType = "debug";
+
   checkFlags = [
     # Dials a blackhole address to assert the error is a connect-phase timeout;
     # the sandbox has no route at all, so it fails fast as "network unreachable".
