From: "bokicoder" <1556588440@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] profile-sync-daemon: 6.50 -> 7.04
Date: Mon, 27 Jul 2026 17:21:10 +0000
Message-ID: <546369.patch.c92dc66eafa3@nixpkgs.nixlore.dev>
In-Reply-To: <546369@nixpkgs.nixlore.dev>
References: <546369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546369/commits/c92dc66eafa346cf100321045ca5ba30f4a42e71
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pr/profile-sync-daemon/package.nix        | 56 +++++++++++++------
 1 file changed, 39 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/pr/profile-sync-daemon/package.nix b/pkgs/by-name/pr/profile-sync-daemon/package.nix
index c5117b370235..fec4387b294a 100644
--- a/pkgs/by-name/pr/profile-sync-daemon/package.nix
+++ b/pkgs/by-name/pr/profile-sync-daemon/package.nix
@@ -1,32 +1,54 @@
 {
   lib,
-  stdenv,
+  stdenvNoCC,
   fetchFromGitHub,
-  util-linux,
-  coreutils,
+  makeWrapper,
+  rsync,
+  kmod,
+  gawk,
+  glib,
+  fuse-overlayfs,
+  fuse3,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "profile-sync-daemon";
-  version = "6.50";
+  version = "7.04";
 
   src = fetchFromGitHub {
     owner = "graysky2";
     repo = "profile-sync-daemon";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-Wb9YLxuu9i9s/Y6trz5NZDU9WRywe3138cp5Q2gWbxM=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-G2w5V9Eq19Jjx7PZcKH8bBZ3tOoghYaPQyMjlwFkARY=";
   };
 
-  installPhase = ''
-    PREFIX=\"\" DESTDIR=$out make install
-    substituteInPlace $out/bin/profile-sync-daemon \
-      --replace "/usr/" "$out/" \
-      --replace "sudo " "/run/wrappers/bin/sudo "
-    # $HOME detection fails (and is unnecessary)
-    sed -i '/^HOME/d' $out/bin/profile-sync-daemon
-    substituteInPlace $out/bin/psd-overlay-helper \
-      --replace "PATH=/usr/bin:/bin" "PATH=${util-linux.bin}/bin:${coreutils}/bin" \
-      --replace "sudo " "/run/wrappers/bin/sudo "
+  nativeBuildInputs = [ makeWrapper ];
+
+  makeFlags = [
+    "PREFIX=$(out)"
+    "INITDIR_SYSTEMD=$(out)/lib/systemd/user"
+  ];
+
+  postInstall = ''
+    substituteInPlace \
+      $out/bin/{profile-sync-daemon,psd-suspend-sync} \
+      $out/lib/systemd/user/psd{.service,-resync.service} \
+      --replace-fail /usr $out
+
+    for f in $out/bin/*; do
+      if [ ! -L "$f" ]; then
+        wrapProgram $f --prefix PATH : ${
+          lib.makeBinPath [
+            rsync
+            kmod
+            gawk
+            glib
+            fuse-overlayfs
+            fuse3
+          ]
+        }
+      fi
+    done
   '';
 
   meta = {
