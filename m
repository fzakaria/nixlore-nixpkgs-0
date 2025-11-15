From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.lttng-modules: 2.13.22 -> 2.14.3
Date: Sat, 15 Nov 2025 06:57:33 +0000
Message-ID: <461835.patch.d967abbd4f83@nixpkgs.nixlore.dev>
In-Reply-To: <461835@nixpkgs.nixlore.dev>
References: <461835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461835/commits/d967abbd4f832ba0bdb632612651192540da6d45
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/lttng/lttng-modules/blob/v2.14.3/ChangeLog
Diff: https://github.com/lttng/lttng-modules/compare/db1de021753a5ed8723868c283640e2286ee972e..0be94330d9e0bd2f6fffa4c54ece0677a9a64b59
---
 pkgs/os-specific/linux/lttng-modules/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/lttng-modules/default.nix b/pkgs/os-specific/linux/lttng-modules/default.nix
index 669f45562cb4..dd43b8352079 100644
--- a/pkgs/os-specific/linux/lttng-modules/default.nix
+++ b/pkgs/os-specific/linux/lttng-modules/default.nix
@@ -6,15 +6,15 @@
   kernelModuleMakeFlags,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "lttng-modules-${kernel.version}";
-  version = "2.13.22";
+  version = "2.14.3";
 
   src = fetchFromGitHub {
     owner = "lttng";
     repo = "lttng-modules";
-    rev = "v${version}";
-    hash = "sha256-0fHjJBG/nTjXX8MVArvKDvn2ho9GLEodqAv/DcHLWis=";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-W9mfCMboVkImqBtUlTxoBkn3IHjjfbZiSaeoeFX5IcM=";
   };
 
   nativeBuildInputs = kernel.moduleBuildDependencies;
@@ -44,4 +44,4 @@ stdenv.mkDerivation rec {
       (lib.versions.majorMinor kernel.modDirVersion) == "5.10"
       || (lib.versions.majorMinor kernel.modDirVersion) == "5.4";
   };
-}
+})
