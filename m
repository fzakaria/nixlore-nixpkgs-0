From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] famistudio: 4.5.3 -> 4.5.4
Date: Thu, 19 Nov 2026 22:16:56 +0000
Message-ID: <590631.patch.986be9d67a4c@nixpkgs.nixlore.dev>
In-Reply-To: <590631@nixpkgs.nixlore.dev>
References: <590631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590631/commits/986be9d67a4c115b72555cf6c5f18b866f3d79c6
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/famistudio/build-native-wrapper.nix | 3 +++
 pkgs/by-name/fa/famistudio/package.nix              | 7 +++++--
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/famistudio/build-native-wrapper.nix b/pkgs/by-name/fa/famistudio/build-native-wrapper.nix
index 6d986ff520d9..bf908921e8c6 100644
--- a/pkgs/by-name/fa/famistudio/build-native-wrapper.nix
+++ b/pkgs/by-name/fa/famistudio/build-native-wrapper.nix
@@ -29,6 +29,9 @@ stdenv.mkDerivation {
     buildInputs
     ;
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   postPatch =
     let
       libnameBase = lib.optionalString stdenv.hostPlatform.isLinux "lib" + depname;
diff --git a/pkgs/by-name/fa/famistudio/package.nix b/pkgs/by-name/fa/famistudio/package.nix
index 69f05cf1b152..fb2590044ab0 100644
--- a/pkgs/by-name/fa/famistudio/package.nix
+++ b/pkgs/by-name/fa/famistudio/package.nix
@@ -30,15 +30,18 @@ let
 in
 buildDotnetModule (finalAttrs: {
   pname = "famistudio";
-  version = "4.5.3";
+  version = "4.5.4";
 
   src = fetchFromGitHub {
     owner = "BleuBleu";
     repo = "FamiStudio";
     tag = finalAttrs.version;
-    hash = "sha256-7TH6UqMYNJKr7UO286jl8V5utCSPGcOl4qJKPElR/2E=";
+    hash = "sha256-FfDOR5NnGw+hvdlQ3p6YBSaqyJiuqX9UmKrWFyqCb3M=";
   };
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   postPatch =
     let
       libname = library: "${library}${stdenvNoCC.hostPlatform.extensions.sharedLibrary}";
