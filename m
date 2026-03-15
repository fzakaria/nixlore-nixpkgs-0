From: "js6pak" <me@6pak.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] msbuild-structured-log-viewer: add a binlog mimetype
Date: Sun, 15 Mar 2026 13:12:49 +0000
Message-ID: <500060.patch.0b2a0da05a5b@nixpkgs.nixlore.dev>
In-Reply-To: <500060@nixpkgs.nixlore.dev>
References: <500060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500060/commits/0b2a0da05a5b8060c9a6f2cddea0d53275a27d62
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
index 6d8a48728159..397673875b46 100644
--- a/pkgs/by-name/ms/msbuild-structured-log-viewer/package.nix
+++ b/pkgs/by-name/ms/msbuild-structured-log-viewer/package.nix
@@ -38,6 +38,7 @@ buildDotnetModule (finalAttrs: {
   ''
   + lib.optionalString stdenv.hostPlatform.isLinux ''
     install -Dm444 $src/src/StructuredLogViewer/icons/msbuild-structured-log-viewer.png $out/share/icons/hicolor/32x32/apps/msbuild-structured-log-viewer.png
+    install -Dm444 ${./mimetype.xml} $out/share/mime/packages/binlog.xml
   ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
     substituteInPlace src/StructuredLogViewer.Avalonia/Info.plist \
@@ -56,6 +57,9 @@ buildDotnetModule (finalAttrs: {
     icon = "msbuild-structured-log-viewer";
     exec = finalAttrs.meta.mainProgram;
     categories = [ "Development" ];
+    mimeTypes = [
+      "application/x-binlog"
+    ];
   };
 
   passthru.updateScript = nix-update-script { };
