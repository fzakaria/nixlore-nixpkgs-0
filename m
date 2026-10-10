From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsStatic.plocate: fix build
Date: Sat, 10 Oct 2026 16:50:12 +0000
Message-ID: <572548.patch.fc351c22647d@nixpkgs.nixlore.dev>
In-Reply-To: <572548@nixpkgs.nixlore.dev>
References: <572548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572548/commits/fc351c22647dbf7488d5b2738158b9fd1b63f257
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plocate/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pl/plocate/package.nix b/pkgs/by-name/pl/plocate/package.nix
index 350d4a657c4e..ea9fd281e492 100644
--- a/pkgs/by-name/pl/plocate/package.nix
+++ b/pkgs/by-name/pl/plocate/package.nix
@@ -5,6 +5,7 @@
   pkg-config,
   meson,
   ninja,
+  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd,
   systemd,
   liburing,
   zstd,
@@ -22,6 +23,12 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     sed -i meson.build \
       -e '/mkdir\.sh/d'
+  ''
+  # musl's <sys/stat.h> (pulled in via <liburing.h>) defines struct statx,
+  # clashing with the <linux/stat.h> include.
+  + lib.optionalString stdenv.hostPlatform.isMusl ''
+    substituteInPlace io_uring_engine.h \
+      --replace-fail '#include <linux/stat.h>' ""
   '';
 
   nativeBuildInputs = [
@@ -31,10 +38,10 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    systemd
     liburing
     zstd
-  ];
+  ]
+  ++ lib.optionals systemdSupport [ systemd ];
 
   mesonFlags = [
     "-Dsystemunitdir=${placeholder "out"}/etc/systemd/system"
