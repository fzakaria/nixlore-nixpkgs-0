From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs_27: 27.0.0-alpha.0.0.0 -> 27.0.0-alpha.0.1.0
Date: Thu, 12 Nov 2026 13:41:59 +0000
Message-ID: <587201.patch.2eeb78a94b63@nixpkgs.nixlore.dev>
In-Reply-To: <587201@nixpkgs.nixlore.dev>
References: <587201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587201/commits/2eeb78a94b6396ac4905626876d888980abc5c0d
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/v27.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/web/nodejs/v27.nix b/pkgs/development/web/nodejs/v27.nix
index c8bf8d2ed0d9..c044815beae2 100644
--- a/pkgs/development/web/nodejs/v27.nix
+++ b/pkgs/development/web/nodejs/v27.nix
@@ -19,8 +19,8 @@ let
       [ ];
 in
 buildNodejs {
-  version = "27.0.0-alpha.0.0.0";
-  sha256 = "b603fcef5f1964bd37111d518eb275f1ebb6362a0fabb5bfaecb3234d4636a37";
+  version = "27.0.0-alpha.0.1.0";
+  sha256 = "01781f9193340d95c859c32150c71adb82ce79640117e6179003ea13f2cdf894";
   patches =
     (lib.optional (!(stdenv.hostPlatform.emulatorAvailable buildPackages)) (fetchpatch2 {
       url = "https://raw.githubusercontent.com/buildroot/buildroot/2f0c31bffdb59fb224387e35134a6d5e09a81d57/package/nodejs/nodejs-src/0003-include-obj-name-in-shared-intermediate.patch";
@@ -43,12 +43,6 @@ buildNodejs {
       ./use-correct-env-in-tests.patch
       ./bin-sh-node-run-v22.patch
       ./use-nix-codesign.patch
-
-      # TODO: remove once included in a release
-      (fetchpatch2 {
-        url = "https://github.com/nodejs/node/commit/d8e22bfdb2bf5f721453ca0b1670f98ef63f4e7f.patch?full_index=1";
-        hash = "sha256-xiwSpWMBgOiIMg1NmNGntkTztlfT6ai7h0LUlDpVvJA=";
-      })
     ]
     ++ gypPatches;
 }
