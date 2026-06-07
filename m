From: "Luca Ruperto" <lukelr2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onedriver: bump to fuse3
Date: Sun, 07 Jun 2026 20:06:31 +0000
Message-ID: <529241.patch.4b9186cb1c7b@nixpkgs.nixlore.dev>
In-Reply-To: <529241@nixpkgs.nixlore.dev>
References: <529241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529241/commits/4b9186cb1c7b45cd0f6bf983facab694a62baba7
X-GitHub-Login: lnk3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onedriver/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/on/onedriver/package.nix b/pkgs/by-name/on/onedriver/package.nix
index c288a3fa3667..e3624ab9b3b3 100644
--- a/pkgs/by-name/on/onedriver/package.nix
+++ b/pkgs/by-name/on/onedriver/package.nix
@@ -5,7 +5,7 @@
   pkg-config,
   webkitgtk_4_1,
   glib,
-  fuse,
+  fuse3,
   installShellFiles,
   wrapGAppsHook3,
   glib-networking,
@@ -34,7 +34,7 @@ buildGoModule {
   buildInputs = [
     webkitgtk_4_1
     glib
-    fuse
+    fuse3
     glib-networking
   ];
 
@@ -63,7 +63,7 @@ buildGoModule {
 
     substituteInPlace $out/lib/systemd/user/onedriver@.service \
       --replace-fail "/usr/bin/onedriver" "$out/bin/onedriver" \
-      --replace-fail "/usr/bin/fusermount" "${wrapperDir}/fusermount"
+      --replace-fail "/usr/bin/fusermount3" "${wrapperDir}/fusermount3"
   '';
 
   meta = {
