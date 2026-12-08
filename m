From: "Issai H" <git@issai.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] filen-desktop: fix rclone lookup location
Date: Tue, 08 Dec 2026 03:50:08 +0000
Message-ID: <599058.patch.b5f07139603d@nixpkgs.nixlore.dev>
In-Reply-To: <599058@nixpkgs.nixlore.dev>
References: <599058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599058/commits/b5f07139603d0582dde5fa62c02e315ae89e3f56
X-GitHub-Login: TheLimifiedLime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/filen-desktop/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/fi/filen-desktop/package.nix b/pkgs/by-name/fi/filen-desktop/package.nix
index 96a98eedcef9..ea104dccb2e8 100644
--- a/pkgs/by-name/fi/filen-desktop/package.nix
+++ b/pkgs/by-name/fi/filen-desktop/package.nix
@@ -86,6 +86,16 @@ buildNpmPackage {
       --replace-fail '[`rclone-''${osToken}-amd64''${ext}`, `rclone-''${osToken}-arm64''${ext}`]' \
         '[`rclone-''${osToken}-${rcloneArch}''${ext}`]'
 
+    # fix rclone lookup location
+    substituteInPlace src/lib/rclone/binary.ts \
+      --replace-fail \
+        'import pathModule from "path"' \
+        'import { app } from "electron"
+        import pathModule from "path"' \
+      --replace-fail \
+        'pathModule.join(process.resourcesPath, "app.asar.unpacked", "bin", "rclone")' \
+        'pathModule.join(pathModule.dirname(app.getAppPath()), "app.asar.unpacked", "bin", "rclone")'
+
     # expect externally installed FUSE drivers.
     substituteInPlace src/lib/rclone/manager.ts \
       --replace-fail 'tryInstallDependencies: true,' 'tryInstallDependencies: false,'
