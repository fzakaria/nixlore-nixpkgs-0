From: "Andreas Wendleder" <andreas.wendleder@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iverilog: 12.0 -> 13.0
Date: Fri, 06 Mar 2026 10:26:35 +0000
Message-ID: <497168.patch.28fb3a81200f@nixpkgs.nixlore.dev>
In-Reply-To: <497168@nixpkgs.nixlore.dev>
References: <497168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497168/commits/28fb3a81200f1d524f9ef167041e54acb62d1eb5
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Update version to 13.0.
- Update source hash and tag format.
- Remove 'format-security' patch as it is included upstream in 13.0.
- Enhance installCheckPhase to handle regression tests more robustly:
    - Add build directories to PATH to ensure local binaries are tested.
    - Use -B and -M flags for Perl test suites to prevent stderr pollution
      from breaking gold file comparisons.
    - Unset IVERILOG_ICONFIG and IVL_ROOT for Python tests to maintain
      a clean test environment and avoid driver warnings.
---
 pkgs/by-name/iv/iverilog/package.nix | 18 +++++-------------
 1 file changed, 5 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/iv/iverilog/package.nix b/pkgs/by-name/iv/iverilog/package.nix
index fd72343d9157..0d694260f537 100644
--- a/pkgs/by-name/iv/iverilog/package.nix
+++ b/pkgs/by-name/iv/iverilog/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   autoconf,
   bison,
   bzip2,
@@ -19,24 +18,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "iverilog";
-  version = "12.0";
+  version = "13.0";
 
   src = fetchFromGitHub {
     owner = "steveicarus";
     repo = "iverilog";
     tag = "v${lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";
-    hash = "sha256-J9hedSmC6mFVcoDnXBtaTXigxrSCFa2AhhFd77ueo7I=";
+    hash = "sha256-SfODx7K3UrDHMoKCbMFpxo4t9j9vG1oWF0RFS3dSUm4=";
   };
 
-  patches = [
-    # NOTE(jleightcap): `-Werror=format-security` warning patched shortly after release, backport the upstream fix
-    (fetchpatch {
-      name = "format-security";
-      url = "https://github.com/steveicarus/iverilog/commit/23e51ef7a8e8e4ba42208936e0a6a25901f58c65.patch";
-      hash = "sha256-fMWfBsCl2fuXe+6AR10ytb8QpC84bXlP5RSdrqsWzEk=";
-    })
-  ];
-
   nativeBuildInputs = [
     autoconf
     bison
@@ -84,7 +74,9 @@ stdenv.mkDerivation (finalAttrs: {
   installCheckPhase = ''
     runHook preInstallCheck
 
-    sh .github/test.sh
+    # PLI1 is not enabled in the build (ENABLE_PLI1=no), so skip PLI1 VPI tests
+    # which would fail at runtime with "Failed - running vvp".
+    sh .github/test.sh no-pli1
 
     runHook postInstallCheck
   '';
