From: "js6pak" <me@6pak.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] msbuild-structured-log-viewer: add a binlog mimetype
Date: Mon, 16 Mar 2026 22:35:21 +0000
Message-ID: <500537.patch.0dbacf459806@nixpkgs.nixlore.dev>
In-Reply-To: <500537@nixpkgs.nixlore.dev>
References: <500537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500537/commits/0dbacf45980637ec2cc52782a581e4518fd0800d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0b2a0da05a5b8060c9a6f2cddea0d53275a27d62)
---
 .../by-name/ms/msbuild-structured-log-viewer/mimetype.xml | 8 ++++++++
 pkgs/by-name/ms/msbuild-structured-log-viewer/package.nix | 4 ++++
 2 files changed, 12 insertions(+)
 create mode 100644 pkgs/by-name/ms/msbuild-structured-log-viewer/mimetype.xml

diff --git a/pkgs/by-name/ms/msbuild-structured-log-viewer/mimetype.xml b/pkgs/by-name/ms/msbuild-structured-log-viewer/mimetype.xml
new file mode 100644
index 000000000000..a8f22189f513
--- /dev/null
+++ b/pkgs/by-name/ms/msbuild-structured-log-viewer/mimetype.xml
@@ -0,0 +1,8 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<mime-info xmlns="http://www.freedesktop.org/standards/shared-mime-info">
+  <mime-type type="application/x-binlog">
+    <comment xml:lang="en">MSBuild Structured Log</comment>
+    <glob pattern="*.binlog"/>
+    <icon name="msbuild-structured-log-viewer" />
+  </mime-type>
+</mime-info>
diff --git a/pkgs/by-name/ms/msbuild-structured-log-viewer/package.nix b/pkgs/by-name/ms/msbuild-structured-log-viewer/package.nix
index 0e0431a514e2..f81acd0ea89b 100644
--- a/pkgs/by-name/ms/msbuild-structured-log-viewer/package.nix
+++ b/pkgs/by-name/ms/msbuild-structured-log-viewer/package.nix
@@ -36,6 +36,7 @@ buildDotnetModule (finalAttrs: {
   ''
   + lib.optionalString stdenv.hostPlatform.isLinux ''
     install -Dm444 $src/src/StructuredLogViewer/icons/msbuild-structured-log-viewer.png $out/share/icons/hicolor/32x32/apps/msbuild-structured-log-viewer.png
+    install -Dm444 ${./mimetype.xml} $out/share/mime/packages/binlog.xml
   ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
     substituteInPlace src/StructuredLogViewer.Avalonia/Info.plist \
@@ -54,6 +55,9 @@ buildDotnetModule (finalAttrs: {
     icon = "msbuild-structured-log-viewer";
     exec = finalAttrs.meta.mainProgram;
     categories = [ "Development" ];
+    mimeTypes = [
+      "application/x-binlog"
+    ];
   };
 
   passthru.updateScript = nix-update-script { };
