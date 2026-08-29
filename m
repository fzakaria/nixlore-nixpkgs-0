From: =?utf-8?q?=D0=90=D1=80=D1=82=D1=91=D0=BC_=D0=91=D0=B5=D0=BB=D0=BE=D1=83?= =?utf-8?q?=D1=81=D0=BE=D0=B2?= <flygrounder@flygrounder.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pinta: fix text tool on linux by adding pango dependency
Date: Sat, 29 Aug 2026 09:29:34 +0000
Message-ID: <557642.patch.b7105abed656@nixpkgs.nixlore.dev>
In-Reply-To: <557642@nixpkgs.nixlore.dev>
References: <557642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557642/commits/b7105abed65624e2701af4740ae39d338d96a860
X-GitHub-Login: Flygrounder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/527173
---
 pkgs/by-name/pi/pinta/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pinta/package.nix b/pkgs/by-name/pi/pinta/package.nix
index 1ab6568aab57..220c12f0c8e3 100644
--- a/pkgs/by-name/pi/pinta/package.nix
+++ b/pkgs/by-name/pi/pinta/package.nix
@@ -8,6 +8,7 @@
   gtk4,
   glib,
   libadwaita,
+  pango,
   intltool,
   wrapGAppsHook4,
   nix-update-script,
@@ -15,7 +16,6 @@
   # Darwin transitive deps
   graphene,
   gettext,
-  pango,
   gdk-pixbuf,
   cairo,
   harfbuzz,
@@ -46,13 +46,13 @@ buildDotnetModule rec {
     gtk4
     glib
     libadwaita
+    pango
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # Transitive dylib deps that Pinta's NativeImportResolver dlopen's by bare name.
     # These are not pulled in by wrapGAppsHook4's LD_LIBRARY_PATH on Darwin, so symlink is needed.
     graphene
     gettext
-    pango
     gdk-pixbuf
     cairo
     harfbuzz
