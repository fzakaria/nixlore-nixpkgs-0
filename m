From: "Clara Engler" <cve@cve.cx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libresprite: fix build issue on aarch64-darwin
Date: Fri, 18 Sep 2026 08:01:41 +0000
Message-ID: <564476.patch.3d77a15338b3@nixpkgs.nixlore.dev>
In-Reply-To: <564476@nixpkgs.nixlore.dev>
References: <564476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564476/commits/3d77a15338b385edf63967fe92d3c4aad058a762
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #564475 by checking for the existence of the file before calling
substitute on it.
---
 pkgs/by-name/li/libresprite/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libresprite/package.nix b/pkgs/by-name/li/libresprite/package.nix
index 87df7ef2e689..5e9898612924 100644
--- a/pkgs/by-name/li/libresprite/package.nix
+++ b/pkgs/by-name/li/libresprite/package.nix
@@ -88,9 +88,11 @@ stdenv.mkDerivation (finalAttrs: {
       install -Dm644 "$src"/doc"$size".png "$dst"/mimetypes/aseprite.png
     done
 
-    substituteInPlace $out/share/thumbnailers/libresprite.thumbnailer \
-      --replace-fail "TryExec=libresprite-thumbnailer" "TryExec=$out/bin/libresprite-thumbnailer" \
-      --replace-fail "Exec=libresprite-thumbnailer" "Exec=$out/bin/libresprite-thumbnailer"
+    if [ -f $out/share/thumbnailers/libresprite.thumbnailer ]; then
+      substituteInPlace $out/share/thumbnailers/libresprite.thumbnailer \
+        --replace-fail "TryExec=libresprite-thumbnailer" "TryExec=$out/bin/libresprite-thumbnailer" \
+        --replace-fail "Exec=libresprite-thumbnailer" "Exec=$out/bin/libresprite-thumbnailer"
+    fi
   '';
 
   passthru.tests = {
