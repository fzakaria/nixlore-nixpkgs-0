From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] vala: enable strictDeps
Date: Fri, 20 Nov 2026 18:36:59 +0000
Message-ID: <590952.patch.7057d6664f77@nixpkgs.nixlore.dev>
In-Reply-To: <590952@nixpkgs.nixlore.dev>
References: <590952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590952/commits/7057d6664f77624028e21ac3341cf26759684386
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/vala/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/compilers/vala/default.nix b/pkgs/development/compilers/vala/default.nix
index da41f834d726..27119344a131 100644
--- a/pkgs/development/compilers/vala/default.nix
+++ b/pkgs/development/compilers/vala/default.nix
@@ -8,6 +8,7 @@
   libxslt,
   autoconf,
   autoreconfHook,
+  bashNonInteractive,
   gnome,
   graphviz,
   glib,
@@ -87,6 +88,7 @@ let
       ++ extraNativeBuildInputs;
 
       buildInputs = [
+        bashNonInteractive
         glib
         libiconv
         libintl
@@ -94,6 +96,8 @@ let
       ++ lib.optional withGraphviz graphviz
       ++ extraBuildInputs;
 
+      strictDeps = true;
+
       enableParallelBuilding = true;
 
       doCheck = false; # fails, requires dbus daemon
