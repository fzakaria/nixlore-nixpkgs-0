From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] telepathy-idle: add glib-networking
Date: Thu, 20 Nov 2025 09:32:34 +0000
Message-ID: <463424.patch.9269ed40a720@nixpkgs.nixlore.dev>
In-Reply-To: <463424@nixpkgs.nixlore.dev>
References: <463424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463424/commits/9269ed40a720546584736ca863a483fe0c01dddc
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/telepathy-idle/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/telepathy-idle/package.nix b/pkgs/by-name/te/telepathy-idle/package.nix
index 52559e120270..9733627f0c5c 100644
--- a/pkgs/by-name/te/telepathy-idle/package.nix
+++ b/pkgs/by-name/te/telepathy-idle/package.nix
@@ -7,6 +7,7 @@
   pkg-config,
   dbus-glib,
   telepathy-glib,
+  glib-networking,
   python3,
   libxslt,
   makeWrapper,
@@ -28,6 +29,7 @@ stdenv.mkDerivation rec {
   ];
   buildInputs = [
     glib
+    glib-networking
     telepathy-glib
     dbus-glib
     libxslt
@@ -36,7 +38,12 @@ stdenv.mkDerivation rec {
 
   preFixup = ''
     wrapProgram "$out/libexec/telepathy-idle" \
-      --prefix GIO_EXTRA_MODULES : "${lib.getLib dconf}/lib/gio/modules"
+      --prefix GIO_EXTRA_MODULES : "${
+        lib.makeSearchPath "lib/gio/modules" [
+          (lib.getLib dconf)
+          glib-networking
+        ]
+      }"
   '';
 
   meta = {
