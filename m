From: "rawquartz" <rawquartz@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] svt-av1: 4.1.0 -> 4.3.1
Date: Thu, 19 Nov 2026 21:38:16 +0000
Message-ID: <590616.patch.8de1dc3cf0fe@nixpkgs.nixlore.dev>
In-Reply-To: <590616@nixpkgs.nixlore.dev>
References: <590616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590616/commits/8de1dc3cf0fe8005f29512a944eeeede0e13c4a8
X-GitHub-Login: rawquartz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs:
- https://github.com/AOMediaCodec/SVT-AV1/releases/tag/v4.2.0
- https://github.com/AOMediaCodec/SVT-AV1/releases/tag/v4.3.0
- https://github.com/AOMediaCodec/SVT-AV1/releases/tag/v4.3.1

Upstream's canonical repo was changed from GitLab to GitHub in v4.3.0
(https://github.com/AOMediaCodec/SVT-AV1/commit/e3d63405f9ba8219913a7276c2c47d10e5d022fe).

Set `ignoredVersions = "-";` in `gitUpdater` so `sort --version-sort`
skips `-rc` and `-cqp-extended` tags (not final releases).
---
 pkgs/by-name/sv/svt-av1/package.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/sv/svt-av1/package.nix b/pkgs/by-name/sv/svt-av1/package.nix
index af3e1dc1b9f8..8f9b8f01e61a 100644
--- a/pkgs/by-name/sv/svt-av1/package.nix
+++ b/pkgs/by-name/sv/svt-av1/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitLab,
+  fetchFromGitHub,
   gitUpdater,
   cmake,
   nasm,
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "svt-av1";
-  version = "4.1.0";
+  version = "4.3.1";
 
-  src = fetchFromGitLab {
+  src = fetchFromGitHub {
     owner = "AOMediaCodec";
     repo = "SVT-AV1";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-NPJG1SsRlG9kGtUwdJa/uP6DAtF09nCctzeorrvjAhQ=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-3Z23LtZNgyimaYGgXQVDrNVNPNSWgZ8fWEsBZuoCSgs=";
   };
 
   nativeBuildInputs = [
@@ -37,6 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     updateScript = gitUpdater {
       rev-prefix = "v";
+      ignoredVersions = "-";
     };
     tests = {
       ffmpeg = ffmpeg.override { withSvtav1 = true; };
@@ -46,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
 
   meta = {
-    homepage = "https://gitlab.com/AOMediaCodec/SVT-AV1";
+    homepage = "https://github.com/AOMediaCodec/SVT-AV1";
     description = "AV1-compliant encoder/decoder library core";
 
     longDescription = ''
@@ -58,7 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
       activities.
     '';
 
-    changelog = "https://gitlab.com/AOMediaCodec/SVT-AV1/-/blob/v${finalAttrs.version}/CHANGELOG.md";
+    changelog = "https://github.com/AOMediaCodec/SVT-AV1/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = with lib.licenses; [
       aom
       bsd3
