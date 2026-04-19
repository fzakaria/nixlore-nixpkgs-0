From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] utfcpp: make it an alias to utf8cpp
Date: Sun, 19 Apr 2026 19:34:17 +0000
Message-ID: <511530.patch.c0f168675876@nixpkgs.nixlore.dev>
In-Reply-To: <511530@nixpkgs.nixlore.dev>
References: <511530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511530/commits/c0f1686758760df315ef007a4fb4678a1e65955d
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #505740 .
---
 pkgs/by-name/ut/utfcpp/package.nix | 36 ------------------------------
 pkgs/top-level/aliases.nix         |  1 +
 2 files changed, 1 insertion(+), 36 deletions(-)
 delete mode 100644 pkgs/by-name/ut/utfcpp/package.nix

diff --git a/pkgs/by-name/ut/utfcpp/package.nix b/pkgs/by-name/ut/utfcpp/package.nix
deleted file mode 100644
index 311eef582cbb..000000000000
--- a/pkgs/by-name/ut/utfcpp/package.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "utfcpp";
-  version = "4.0.9";
-
-  src = fetchFromGitHub {
-    owner = "nemtrif";
-    repo = "utfcpp";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-0FgMKHymFOA3BM7VS8US2is8TmQlL/wWj4nSRihqcDo=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-  ];
-
-  cmakeFlags = [
-    (lib.cmakeBool "UTF8CPP_ENABLE_TESTS" true)
-  ];
-  doCheck = true;
-
-  meta = {
-    description = "UTF-8 with C++ in a Portable Way";
-    homepage = "https://github.com/nemtrif/utfcpp";
-    license = lib.licenses.boost;
-    maintainers = with lib.maintainers; [ doronbehar ];
-    mainProgram = "utfcpp";
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1e51664720bd..e1e21c97de12 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -256,6 +256,7 @@ mapAliases {
   fetchFromGithub = throw "You meant fetchFromGitHub, with a capital H"; # preserve, reason: common typo
   fuse2fs = if stdenv.hostPlatform.isLinux then e2fsprogs.fuse2fs else null; # Added 2022-03-27 preserve, reason: convenience, arch has a package named fuse2fs too.
   uclibc = uclibc-ng; # preserve, because uclibc-ng can't be used in config string
+  utfcpp = utf8cpp; # Added 2026-04-02. preserve, reason: Upstream calls it `utfcpp`, but `utf8cpp` is as common as `utfcpp` in other distros, see https://repology.org/project/utfcpp/information
   wlroots = wlroots_0_20; # preserve, reason: wlroots is unstable, we must keep depending on 'wlroots_0_*', convert to package after a stable(1.x) release
   wormhole-rs = magic-wormhole-rs; # Added 2022-05-30. preserve, reason: Arch package name, main binary name
 
