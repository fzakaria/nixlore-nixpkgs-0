From: "SamLukeYes" <samlukeyes123@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] waydroid-helper: add e2fsprogs and unzip to path
Date: Mon, 28 Jul 2025 17:30:08 +0000
Message-ID: <429140.patch.6a099cf6004c@nixpkgs.nixlore.dev>
In-Reply-To: <429140@nixpkgs.nixlore.dev>
References: <429140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429140/commits/6a099cf6004c3692f108c5f7e303d38760fd20cf
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waydroid-helper/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wa/waydroid-helper/package.nix b/pkgs/by-name/wa/waydroid-helper/package.nix
index 3a6137c41ff2..6df9a186df4a 100644
--- a/pkgs/by-name/wa/waydroid-helper/package.nix
+++ b/pkgs/by-name/wa/waydroid-helper/package.nix
@@ -16,8 +16,10 @@
   dbus,
   systemd,
   bash,
+  e2fsprogs,
   fakeroot,
   gobject-introspection,
+  unzip,
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -82,7 +84,11 @@ python3Packages.buildPythonApplication rec {
 
   makeWrapperArgs = [
     "\${gappsWrapperArgs[@]}"
-    "--prefix PATH : ${lib.makeBinPath [ fakeroot ]}"
+    "--prefix PATH : ${lib.makeBinPath [
+      e2fsprogs
+      fakeroot
+      unzip
+    ]}"
   ];
 
   postInstallCheck = ''
