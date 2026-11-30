From: "TheToddLuci0" <26094248+TheToddLuci0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] otfcc: remove
Date: Mon, 30 Nov 2026 18:50:28 +0000
Message-ID: <595713.patch.f70a8b8456d8@nixpkgs.nixlore.dev>
In-Reply-To: <595713@nixpkgs.nixlore.dev>
References: <595713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595713/commits/f70a8b8456d86afbab0e9b443e290840b569d63b
X-GitHub-Login: TheToddLuci0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Repo was archived June 2022.

CVE-2022-33047 and 86 more med/low, though most appear to be automated asan output that mitre approved in bulk.
https://nvd.nist.gov/vuln/search?sortOrder=3&sortDirection=1&keyword=%22OTFCC%22&resultType=records
---
 pkgs/by-name/ot/otfcc/fix-aarch64.patch    | 22 ----------
 pkgs/by-name/ot/otfcc/move-makefiles.patch | 13 ------
 pkgs/by-name/ot/otfcc/package.nix          | 48 ----------------------
 pkgs/top-level/aliases.nix                 |  1 +
 4 files changed, 1 insertion(+), 83 deletions(-)
 delete mode 100644 pkgs/by-name/ot/otfcc/fix-aarch64.patch
 delete mode 100644 pkgs/by-name/ot/otfcc/move-makefiles.patch
 delete mode 100644 pkgs/by-name/ot/otfcc/package.nix

diff --git a/pkgs/by-name/ot/otfcc/fix-aarch64.patch b/pkgs/by-name/ot/otfcc/fix-aarch64.patch
deleted file mode 100644
index 80fcb625658f..000000000000
--- a/pkgs/by-name/ot/otfcc/fix-aarch64.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-diff --git a/premake5.lua b/premake5.lua
-index 997fd79..54a20a0 100644
---- a/premake5.lua
-+++ b/premake5.lua
-@@ -49,7 +49,7 @@ end
- workspace "otfcc"
- 	configurations { "release", "debug" }
- 	
--	platforms { "x64", "x86" }
-+	platforms { "x64", "x86", "arm" }
- 	filter "action:xcode4"
- 		platforms { "x64" }
- 	filter {}
-@@ -67,6 +67,8 @@ workspace "otfcc"
- 		architecture "x86"
- 	filter "platforms:x64"
- 		architecture "x64"
-+	filter "platforms:arm"
-+		architecture "arm"
- 	filter {}
- 	
- 	filter "action:vs2017"
diff --git a/pkgs/by-name/ot/otfcc/move-makefiles.patch b/pkgs/by-name/ot/otfcc/move-makefiles.patch
deleted file mode 100644
index 961c47b3b45a..000000000000
--- a/pkgs/by-name/ot/otfcc/move-makefiles.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/premake5.lua b/premake5.lua
-index 997fd79..54a20a0 100644
---- a/premake5.lua
-+++ b/premake5.lua
-@@ -88,7 +90,7 @@ workspace "otfcc"
- 		flags { "StaticRuntime" }
- 		includedirs { "dep/polyfill-msvc" }
- 	filter "action:gmake"
--		location "build/gmake"
-+		location "."
- 	filter "action:xcode4"
- 		location "build/xcode"
- 	filter {}
diff --git a/pkgs/by-name/ot/otfcc/package.nix b/pkgs/by-name/ot/otfcc/package.nix
deleted file mode 100644
index 8b02a2f266c7..000000000000
--- a/pkgs/by-name/ot/otfcc/package.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  premake5,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "otfcc";
-  version = "0.10.4";
-
-  # archived by the owner on Jun 3, 2022. No viable forks.
-  src = fetchFromGitHub {
-    owner = "caryll";
-    repo = "otfcc";
-    rev = "v${version}";
-    sha256 = "1nrkzpqklfpqsccji4ans40rj88l80cv7dpxwx4g577xrvk13a0f";
-  };
-
-  nativeBuildInputs = [ premake5 ];
-
-  patches = [
-    ./fix-aarch64.patch
-    ./move-makefiles.patch
-  ];
-
-  postPatch = ''
-    substituteInPlace premake5.lua \
-      --replace-fail 'flags { "StaticRuntime" }' 'staticruntime "On"'
-  '';
-
-  buildFlags = lib.optionals stdenv.hostPlatform.isAarch64 [ "config=release_arm" ];
-
-  installPhase = ''
-    mkdir -p $out/bin
-    cp bin/release-*/otfcc* $out/bin/
-  '';
-
-  enableParallelBuilding = true;
-
-  meta = {
-    description = "Optimized OpenType builder and inspector";
-    homepage = "https://github.com/caryll/otfcc";
-    license = lib.licenses.asl20;
-    platforms = lib.platforms.unix;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 834f5df7736f..eda940e0f1f3 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2152,6 +2152,7 @@ mapAliases {
   osmtogeojson = throw "'osmtogeojson' has been removed as it was unmaintained upstream"; # Added 2026-02-22
   ossec-agent = throw "'ossec-agent' has been removed due to lack of maintenance"; # Added 2025-11-08
   ossec-server = throw "'ossec-server' has been removed due to lack of maintenance"; # Added 2025-11-08
+  otfcc = throw "'otfcc' has been removed as it was archived in 2022 and has known vulnerabilities"; # Added 2026-11-30
   overrideLibcxx = throw "overrideLibcxx has been removed, as it was no longer used and Darwin now uses libc++ from the latest SDK; see the Nixpkgs 25.11 release notes for details"; # Added 2025-09-15
   overrideSDK = throw "overrideSDK has been removed as it was a legacy compatibility stub. See <https://nixos.org/manual/nixpkgs/stable/#sec-darwin-legacy-frameworks-overrides> for migration instructions"; # Added 2025-08-04
   owl = throw "'owl' has been removed as it was broken and unmaintained upstream"; # Added 2026-05-24
