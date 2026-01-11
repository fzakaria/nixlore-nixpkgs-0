From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] budgie-systemmonitor-applet: Fix build with budgie-desktop 10.10.0
Date: Sun, 11 Jan 2026 04:29:07 +0000
Message-ID: <478923.patch.149da5b57be5@nixpkgs.nixlore.dev>
In-Reply-To: <478923@nixpkgs.nixlore.dev>
References: <478923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478923/commits/149da5b57be50fe138e10fcb4a3edb7b4b6f266c
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/budgie-systemmonitor-applet/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bu/budgie-systemmonitor-applet/package.nix b/pkgs/by-name/bu/budgie-systemmonitor-applet/package.nix
index 462a6daa5bf8..3c6aefe451c5 100644
--- a/pkgs/by-name/bu/budgie-systemmonitor-applet/package.nix
+++ b/pkgs/by-name/bu/budgie-systemmonitor-applet/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   glib,
   gtk3,
+  gtk-layer-shell,
   libgee,
   libgtop,
   libpeas2,
@@ -43,6 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     budgie-desktop
     glib
     gtk3
+    gtk-layer-shell
     libgee
     libgtop
     libpeas2
@@ -53,7 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
     # https://github.com/prateekmedia/budgie-systemmonitor-applet/issues/4
     substituteInPlace meson.build \
       --replace-fail "dependency('libpeas-1.0', version: '>= 1.8.0')" "dependency('libpeas-2')" \
-      --replace-fail "dependency('budgie-1.0', version: '>= 2')" "dependency('budgie-2.0')"
+      --replace-fail "dependency('budgie-1.0', version: '>= 2')" "dependency('budgie-3.0')"
   '';
 
   passthru = {
