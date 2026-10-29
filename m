From: "Mirza Arnaut" <mirza.arnaut45@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onedpl: 2022.11.1 -> 2022.14.0
Date: Thu, 29 Oct 2026 12:47:49 +0000
Message-ID: <580501.patch.bcdbf8e5aeb2@nixpkgs.nixlore.dev>
In-Reply-To: <580501@nixpkgs.nixlore.dev>
References: <580501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580501/commits/bcdbf8e5aeb24849b89475941e7ac07a5ae3db62
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream changed its tag scheme from `oneDPL-<version>-release` to
`oneDPL-release-<version>` starting with 2022.12.0, so the update
script never found a newer version. Adjust the tag and the
`--version-regex` accordingly; the old regex also carried literal
single quotes into nix-update's argv, so it could not match anyway.

Changelog: https://github.com/uxlfoundation/oneDPL/releases/tag/oneDPL-release-2022.14.0

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/on/onedpl/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/on/onedpl/package.nix b/pkgs/by-name/on/onedpl/package.nix
index fb0e606ab890..b18cc2375925 100644
--- a/pkgs/by-name/on/onedpl/package.nix
+++ b/pkgs/by-name/on/onedpl/package.nix
@@ -8,7 +8,7 @@
 }:
 intelLlvmStdenv.mkDerivation (finalAttrs: {
   pname = "onedpl";
-  version = "2022.11.1";
+  version = "2022.14.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -16,8 +16,8 @@ intelLlvmStdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "uxlfoundation";
     repo = "oneDPL";
-    tag = "oneDPL-${finalAttrs.version}-release";
-    hash = "sha256-NfyV34mdKfCxlU+l6ETKWcC9MwvVEgwcBedtLe6WCV4=";
+    tag = "oneDPL-release-${finalAttrs.version}";
+    hash = "sha256-0MvUSxT1DYXAGJ5JzdYLPm9B8vg3DKTY50bpMp4ysaU=";
   };
 
   nativeBuildInputs = [
@@ -39,7 +39,7 @@ intelLlvmStdenv.mkDerivation (finalAttrs: {
   passthru.updateScript = nix-update-script {
     extraArgs = [
       "--version-regex"
-      "'oneDPL-(.*)-release'"
+      "oneDPL-release-(\\d+\\.\\d+\\.\\d+)"
     ];
   };
 
