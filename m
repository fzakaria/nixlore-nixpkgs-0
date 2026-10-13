From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shipwright: 9.2.3 -> 9.3.0, fix darwin
Date: Tue, 13 Oct 2026 13:03:18 +0000
Message-ID: <571564.c6146173884@nixpkgs.nixlore.dev>
In-Reply-To: <571564@nixpkgs.nixlore.dev>
References: <571564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571564#issuecomment-6146173884
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@qubitnano Darwin build is broken on 9.3.0: the new yaml-cpp dep makes CMake scan for C++ modules, and the scanner can't find libc++ headers (known issue, see #452260). Turning the scan off fixes it, plus skipping `tinyxml2.pc` on darwin.

Skipping `tinyxml2.pc` only drops that one file. tinyxml2 is a bundled static lib linked into `soh`, so the app is unaffected.

Tested on aarch64-darwin and x86_64-linux:

```diff
diff --git a/pkgs/by-name/sh/shipwright/package.nix b/pkgs/by-name/sh/shipwright/package.nix
index 0048265f6322..0c1ad1ae49e5 100644
--- a/pkgs/by-name/sh/shipwright/package.nix
+++ b/pkgs/by-name/sh/shipwright/package.nix
@@ -188,6 +188,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     (lib.cmakeBool "NON_PORTABLE" true)
+    (lib.cmakeBool "CMAKE_CXX_SCAN_FOR_MODULES" false)
     (lib.cmakeFeature "CMAKE_INSTALL_PREFIX" "${placeholder "out"}/lib")
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_DR_LIBS" "${dr_libs}")
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_IMGUI" "${imgui'}")
@@ -204,6 +205,8 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_METALCPP" "${metalcpp}")
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_SPDLOG" "${spdlog}")
+    # The generated .pc joins absolute install dirs with a prefix, tripping cmake's pc-file check
+    (lib.cmakeBool "tinyxml2_INSTALL_PKGCONFIG" false)
   ];
 
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-Wno-int-conversion -Wno-implicit-int -Wno-elaborated-enum-base";
```

Disclosure:
_Assisted-by: Claude Code (Claude Sonnet 5.5 for the fix, Claude Opus 5.5 for this comment); I reviewed the change and the builds._
