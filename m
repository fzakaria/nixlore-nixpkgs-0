From: "Raw Quartz" <222458886+rawquartz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] svt-av1: 4.1.0 -> 4.2.0
Date: Fri, 30 Oct 2026 15:45:18 +0000
Message-ID: <581024.patch.5352f13cffbb@nixpkgs.nixlore.dev>
In-Reply-To: <581024@nixpkgs.nixlore.dev>
References: <581024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581024/commits/5352f13cffbbe128de08fed07fe11f666499294d
X-GitHub-Login: rawquartz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://gitlab.com/AOMediaCodec/SVT-AV1/-/blob/v4.2.0/CHANGELOG.md

Ignore hyphenated tag suffixes (`-rc`, `-cqp-extended`) in `gitUpdater`
so `sort --version-sort` does not rank pre-release or experimental tags
above final releases.

Assisted-by: Antigravity (Gemini 4)
---
 pkgs/by-name/sv/svt-av1/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sv/svt-av1/package.nix b/pkgs/by-name/sv/svt-av1/package.nix
index 4ad68f820e08..bcab1c6dcfa4 100644
--- a/pkgs/by-name/sv/svt-av1/package.nix
+++ b/pkgs/by-name/sv/svt-av1/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "svt-av1";
-  version = "4.1.0";
+  version = "4.2.0";
 
   src = fetchFromGitLab {
     owner = "AOMediaCodec";
     repo = "SVT-AV1";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-NPJG1SsRlG9kGtUwdJa/uP6DAtF09nCctzeorrvjAhQ=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-UF2g+QIlXOqtlp11QHqundyKHo0g7xIuQB0kg4vN8oY=";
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
