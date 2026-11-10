From: "Raw Quartz" <rawquartz@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] svt-av1: 4.1.0 -> 4.3.0
Date: Tue, 10 Nov 2026 21:07:16 +0000
Message-ID: <586401.patch.2f379e41616a@nixpkgs.nixlore.dev>
In-Reply-To: <586401@nixpkgs.nixlore.dev>
References: <586401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586401/commits/2f379e41616a2eafe5f4aef5e70d8053eb8099aa
X-GitHub-Login: rawquartz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs:
- https://github.com/AOMediaCodec/SVT-AV1/releases/tag/v4.2.0
- https://github.com/AOMediaCodec/SVT-AV1/releases/tag/v4.3.0

Upstream migrated the canonical repository from GitLab to GitHub in
v4.3.0 (https://github.com/AOMediaCodec/SVT-AV1/commit/e3d63405f9ba8219913a7276c2c47d10e5d022fe),
so switch `src`, `meta.homepage`, and `meta.changelog` to GitHub.

Also set `ignoredVersions = "-";` in `gitUpdater` so `sort --version-sort`
skips `-rc` and `-cqp-extended` tags instead of ranking them above
final releases.

Assisted-by: Antigravity (Gemini 4 Argon)
---
 pkgs/by-name/sv/svt-av1/package.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/sv/svt-av1/package.nix b/pkgs/by-name/sv/svt-av1/package.nix
index 4ad68f820e08..0b79b24528be 100644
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
+  version = "4.3.0";
 
-  src = fetchFromGitLab {
+  src = fetchFromGitHub {
     owner = "AOMediaCodec";
     repo = "SVT-AV1";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-NPJG1SsRlG9kGtUwdJa/uP6DAtF09nCctzeorrvjAhQ=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-JE8NAqy3QeGy1u6dnG4PQuci75DgCfIE21DiWeYgajU=";
   };
 
   nativeBuildInputs = [
@@ -35,6 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     updateScript = gitUpdater {
       rev-prefix = "v";
+      ignoredVersions = "-";
     };
     tests = {
       ffmpeg = ffmpeg.override { withSvtav1 = true; };
@@ -42,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   meta = {
-    homepage = "https://gitlab.com/AOMediaCodec/SVT-AV1";
+    homepage = "https://github.com/AOMediaCodec/SVT-AV1";
     description = "AV1-compliant encoder/decoder library core";
 
     longDescription = ''
@@ -54,7 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
       activities.
     '';
 
-    changelog = "https://gitlab.com/AOMediaCodec/SVT-AV1/-/blob/v${finalAttrs.version}/CHANGELOG.md";
+    changelog = "https://github.com/AOMediaCodec/SVT-AV1/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = with lib.licenses; [
       aom
       bsd3
