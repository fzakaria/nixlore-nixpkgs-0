From: "SamLukeYes" <samlukeyes123@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] waydroid-helper: add bindfs and fuse to path
Date: Mon, 28 Jul 2025 17:30:11 +0000
Message-ID: <429140.patch.43f3acb42eb4@nixpkgs.nixlore.dev>
In-Reply-To: <429140@nixpkgs.nixlore.dev>
References: <429140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429140/commits/43f3acb42eb4ac2164e0c77eb649b47e8058b039
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waydroid-helper/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/wa/waydroid-helper/package.nix b/pkgs/by-name/wa/waydroid-helper/package.nix
index 38c79c1b5af2..6ec1072316bc 100644
--- a/pkgs/by-name/wa/waydroid-helper/package.nix
+++ b/pkgs/by-name/wa/waydroid-helper/package.nix
@@ -16,8 +16,10 @@
   dbus,
   systemd,
   bash,
+  bindfs,
   e2fsprogs,
   fakeroot,
+  fuse,
   gobject-introspection,
   unzip,
 }:
@@ -86,8 +88,10 @@ python3Packages.buildPythonApplication rec {
     "\${gappsWrapperArgs[@]}"
     "--prefix PATH : ${
       lib.makeBinPath [
+        bindfs
         e2fsprogs
         fakeroot
+        fuse
         unzip
       ]
     }"
