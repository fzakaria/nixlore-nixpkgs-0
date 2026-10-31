From: "Allsimon" <simon.allegraud@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] digital: build with full jdk
Date: Sat, 31 Oct 2026 22:40:12 +0000
Message-ID: <581567.patch.21354487cf18@nixpkgs.nixlore.dev>
In-Reply-To: <581567@nixpkgs.nixlore.dev>
References: <581567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581567/commits/21354487cf18eef519e553eb7db6cb5553dc98d4
X-GitHub-Login: Allsimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SVG export and shape tests need AWT, which is missing from jdk_headless,
the default mvnJdk since maven.buildMavenPackage switched to maven's jdk.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/di/digital/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/di/digital/package.nix b/pkgs/by-name/di/digital/package.nix
index 21d45b5d05df..97f230ddca29 100644
--- a/pkgs/by-name/di/digital/package.nix
+++ b/pkgs/by-name/di/digital/package.nix
@@ -4,6 +4,7 @@
   makeDesktopItem,
   copyDesktopItems,
   makeWrapper,
+  jdk,
   jre,
   maven,
 }:
@@ -33,6 +34,9 @@ maven.buildMavenPackage (finalAttrs: {
   mvnParameters = "-Pno-git-rev -Dgit.commit.id.describe=v${finalAttrs.version} -Dproject.build.outputTimestamp=2024-09-03T14:02:31+02:00 -DbuildTimestamp=2024-09-03T14:02:31+02:00";
   mvnHash = "sha256-g6gev7ZVhQSzPgUj496E/QjQnQ3rIcBq4o8a/r5x8FA=";
 
+  # SVG export and shape tests need AWT, missing from maven's default jdk_headless
+  mvnJdk = jdk;
+
   nativeBuildInputs = [
     copyDesktopItems
     makeWrapper
