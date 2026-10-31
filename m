From: "Allsimon" <simon.allegraud@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ninjabrain-bot: build with full jdk
Date: Sat, 31 Oct 2026 22:43:14 +0000
Message-ID: <581568.patch.87e039117f38@nixpkgs.nixlore.dev>
In-Reply-To: <581568@nixpkgs.nixlore.dev>
References: <581568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581568/commits/87e039117f3823a6e1f60c1fe79e87c846a01475
X-GitHub-Login: Allsimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

UI tests need AWT, which is missing from jdk_headless,
the default mvnJdk since maven.buildMavenPackage switched to maven's jdk.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ni/ninjabrain-bot/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ni/ninjabrain-bot/package.nix b/pkgs/by-name/ni/ninjabrain-bot/package.nix
index 2ef602b3f88b..c51707ee4e41 100644
--- a/pkgs/by-name/ni/ninjabrain-bot/package.nix
+++ b/pkgs/by-name/ni/ninjabrain-bot/package.nix
@@ -6,6 +6,7 @@
   makeWrapper,
   copyDesktopItems,
   makeDesktopItem,
+  jdk,
   jre,
   libxkbcommon,
   libx11,
@@ -48,6 +49,9 @@ maven.buildMavenPackage (finalAttrs: {
   mvnParameters = "assembly:single";
   mvnHash = "sha256-Zkw9kHMe2VNyHW/X6Xy0qvlibKPTV7pArA5M1YgnVLA=";
 
+  # UI tests need AWT, missing from maven's default jdk_headless
+  mvnJdk = jdk;
+
   nativeBuildInputs = [
     makeWrapper
     copyDesktopItems
