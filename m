From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] spdlog: 1.15.2 -> 1.15.3
Date: Tue, 05 Aug 2025 17:18:01 +0000
Message-ID: <431227.patch.dc1a255cb590@nixpkgs.nixlore.dev>
In-Reply-To: <431227@nixpkgs.nixlore.dev>
References: <431227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431227/commits/dc1a255cb5906b8020165659ec841481df880015
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/gabime/spdlog/compare/v1.15.2...v1.15.3

Changelog: https://github.com/gabime/spdlog/releases/tag/v1.15.3
---
 pkgs/by-name/sp/spdlog/package.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/sp/spdlog/package.nix b/pkgs/by-name/sp/spdlog/package.nix
index fe23aa839f5f..d7a205d02b5c 100644
--- a/pkgs/by-name/sp/spdlog/package.nix
+++ b/pkgs/by-name/sp/spdlog/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   fmt,
   catch2_3,
@@ -15,20 +16,23 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "spdlog";
-  version = "1.15.2";
+  version = "1.15.3";
 
   src = fetchFromGitHub {
     owner = "gabime";
     repo = "spdlog";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9RhB4GdFjZbCIfMOWWriLAUf9DE/i/+FTXczr0pD0Vg=";
+    hash = "sha256-0rOR9G2Y4Z4OBZtUHxID0s1aXN9ejodHrurlVCA0pIo=";
   };
 
-  postPatch = ''
+  patches = [
     # https://github.com/gabime/spdlog/pull/3451
-    substituteInPlace tests/CMakeLists.txt \
-      --replace-fail 'COMMAND ''${test_target})' 'COMMAND ''${test_target} --order decl)'
-  '';
+    (fetchpatch {
+      name = "catch2-3.9.0-compat.patch";
+      url = "https://github.com/gabime/spdlog/commit/3edc8036dbf3c7cdf0e460a913ae294c87ae90dc.patch";
+      hash = "sha256-0XtNaAvDGpSTtQZjxmLbHOoY4OMZDJfLDzBh7gNQh2c=";
+    })
+  ];
 
   nativeBuildInputs = [ cmake ];
   # Required to build tests, even if they aren't executed
