From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] klipper-estimator: fix build by using vendored libgit2
Date: Sat, 14 Nov 2026 01:42:55 +0000
Message-ID: <587931.patch.14c8c9aa7946@nixpkgs.nixlore.dev>
In-Reply-To: <587931@nixpkgs.nixlore.dev>
References: <587931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587931/commits/14c8c9aa79460cf344817428cf69a6e4603d113d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cause: cargoSetupHook sets LIBGIT2_NO_VENDOR=1 since #537108, but libgit2-sys 0.16 needs libgit2 1.7 while nixpkgs has libgit2 1.9, so the build script finds no compatible system libgit2 and aborts. Upstream still pins the old libgit2-sys.

Fix: Set LIBGIT2_NO_VENDOR=0 in preBuild so libgit2-sys uses its bundled copy.

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/by-name/kl/klipper-estimator/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/kl/klipper-estimator/package.nix b/pkgs/by-name/kl/klipper-estimator/package.nix
index a09a483454ec..b2c20fd0a175 100644
--- a/pkgs/by-name/kl/klipper-estimator/package.nix
+++ b/pkgs/by-name/kl/klipper-estimator/package.nix
@@ -32,6 +32,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [ pkg-config ];
 
+  # libgit2-sys 0.16 needs libgit2 1.7, nixpkgs has 1.9: use the bundled copy
+  preBuild = ''
+    export LIBGIT2_NO_VENDOR=0
+  '';
+
   meta = {
     description = "Tool for determining the time a print will take using the Klipper firmware";
     homepage = "https://github.com/Annex-Engineering/klipper_estimator";
