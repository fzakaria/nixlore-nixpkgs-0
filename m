From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] python3.pkgs.qtile: allow to override wlroots version more easily
Date: Tue, 23 Dec 2025 13:09:12 +0000
Message-ID: <473576.patch.c127010b194a@nixpkgs.nixlore.dev>
In-Reply-To: <473576@nixpkgs.nixlore.dev>
References: <473576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473576/commits/c127010b194a38213b3e7a0b6ac170552902674f
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qtile/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/qtile/default.nix b/pkgs/development/python-modules/qtile/default.nix
index e87824dc9575..80ff05f9b579 100644
--- a/pkgs/development/python-modules/qtile/default.nix
+++ b/pkgs/development/python-modules/qtile/default.nix
@@ -60,7 +60,8 @@ buildPythonPackage rec {
     "QTILE_CAIRO_PATH" = "${lib.getDev cairo}/include/cairo";
     "QTILE_PIXMAN_PATH" = "${lib.getDev pixman}/include/pixman-1";
     "QTILE_LIBDRM_PATH" = "${lib.getDev libdrm}/include/libdrm";
-    "QTILE_WLROOTS_PATH" = "${lib.getDev wlroots}/include/wlroots-0.19";
+    "QTILE_WLROOTS_PATH" =
+      "${lib.getDev wlroots}/include/wlroots-${lib.versions.majorMinor wlroots.version}";
   };
 
   pypaBuildFlags = [
