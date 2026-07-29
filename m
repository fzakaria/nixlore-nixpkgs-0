From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsStatic.giflib: fix build
Date: Wed, 29 Jul 2026 22:35:56 +0000
Message-ID: <547234.patch.c19ea82edf35@nixpkgs.nixlore.dev>
In-Reply-To: <547234@nixpkgs.nixlore.dev>
References: <547234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547234/commits/c19ea82edf35d4f88aabd8d3504fb679d11ee462
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/giflib/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gi/giflib/package.nix b/pkgs/by-name/gi/giflib/package.nix
index 1fa7deb61a00..61e7d8a80f71 100644
--- a/pkgs/by-name/gi/giflib/package.nix
+++ b/pkgs/by-name/gi/giflib/package.nix
@@ -57,11 +57,9 @@ stdenv.mkDerivation (finalAttrs: {
   ''
   + lib.optionalString stdenv.hostPlatform.isStatic ''
     # Upstream build system does not support NOT building shared libraries.
-    sed -i '/all:/ s/$(LIBGIFSO)//' Makefile
-    sed -i '/all:/ s/$(LIBUTILSO)//' Makefile
-    sed -i '/-m 755 $(LIBGIFSO)/ d' Makefile
-    sed -i '/ln -sf $(LIBGIFSOVER)/ d' Makefile
-    sed -i '/ln -sf $(LIBGIFSOMAJOR)/ d' Makefile
+    substituteInPlace Makefile \
+      --replace-fail "all: shared-lib static-lib $(UTILS)" "all: static-lib $(UTILS)" \
+      --replace-fail "install-lib: install-static-lib install-shared-lib" "install-lib: install-static-lib"
   '';
 
   passthru.tests = {
