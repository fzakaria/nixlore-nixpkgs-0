From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/39] accerciser: switch to python3Packages set from python3.pkgs
Date: Fri, 08 May 2026 15:49:37 +0000
Message-ID: <518115.patch.099e9709474e@nixpkgs.nixlore.dev>
In-Reply-To: <518115@nixpkgs.nixlore.dev>
References: <518115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518115/commits/099e9709474e57c46477b41457312b168c58cf74
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/accerciser/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ac/accerciser/package.nix b/pkgs/by-name/ac/accerciser/package.nix
index c7a7b125c829..66e5556c1ae5 100644
--- a/pkgs/by-name/ac/accerciser/package.nix
+++ b/pkgs/by-name/ac/accerciser/package.nix
@@ -10,14 +10,14 @@
   wrapGAppsHook3,
   gobject-introspection,
   itstool,
-  python3,
+  python3Packages,
   at-spi2-core,
   gettext,
   libwnck,
   librsvg,
 }:
 
-python3.pkgs.buildPythonApplication (finalAttrs: {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "accerciser";
   version = "3.48.0";
 
@@ -46,7 +46,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     librsvg
   ];
 
-  propagatedBuildInputs = with python3.pkgs; [
+  propagatedBuildInputs = with python3Packages; [
     dbus-python
     ipython
     pyatspi
