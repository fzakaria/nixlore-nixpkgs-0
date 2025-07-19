From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcryptui: fix build with gettext 0.25
Date: Sat, 19 Jul 2025 14:41:52 +0000
Message-ID: <426682.patch.33fe468f3297@nixpkgs.nixlore.dev>
In-Reply-To: <426682@nixpkgs.nixlore.dev>
References: <426682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426682/commits/33fe468f32971842c5787073059883ffaf943eef
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libcryptui/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/libcryptui/default.nix b/pkgs/development/libraries/libcryptui/default.nix
index a019b9437ec8..26cb2f33b42d 100644
--- a/pkgs/development/libraries/libcryptui/default.nix
+++ b/pkgs/development/libraries/libcryptui/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   autoreconfHook,
+  gettext,
   pkg-config,
   intltool,
   glib,
@@ -51,6 +52,11 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
+  preAutoreconf = ''
+    # error: possibly undefined macro: AM_NLS
+    cp ${gettext}/share/gettext/m4/nls.m4 m4
+  '';
+
   passthru = {
     updateScript = gnome.updateScript {
       packageName = pname;
