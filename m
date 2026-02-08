From: "Jingles" <45833444+Jingles52@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zed-editor: fix remote binary name
Date: Sun, 08 Feb 2026 15:57:00 +0000
Message-ID: <488384.patch.1d647e7aaf54@nixpkgs.nixlore.dev>
In-Reply-To: <488384@nixpkgs.nixlore.dev>
References: <488384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488384/commits/1d647e7aaf541358b2297b1fcac9d9819009d48e
X-GitHub-Login: Jingles52
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zed-editor/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
index 7a87a841a22e..42988cff2d4e 100644
--- a/pkgs/by-name/ze/zed-editor/package.nix
+++ b/pkgs/by-name/ze/zed-editor/package.nix
@@ -49,6 +49,7 @@
 assert withGLES -> stdenv.hostPlatform.isLinux;
 
 let
+  channel = "stable";
   executableName = "zeditor";
   # Based on vscode.fhs
   # Zed allows for users to download and use extensions
@@ -284,7 +285,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     )
   ''
   + lib.optionalString buildRemoteServer ''
-    install -Dm755 $release_target/remote_server $remote_server/bin/zed-remote-server-stable-$version
+    install -Dm755 $release_target/remote_server $remote_server/bin/zed-remote-server-${channel}-$version+${channel}
   ''
   + ''
     runHook postInstall
@@ -318,7 +319,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     tests = {
       remoteServerVersion = testers.testVersion {
         package = finalAttrs.finalPackage.remote_server;
-        command = "zed-remote-server-stable-${finalAttrs.version} version";
+        command = "zed-remote-server-${channel}-${finalAttrs.version}+${channel} version";
       };
     }
     // lib.optionalAttrs stdenv.hostPlatform.isLinux {
