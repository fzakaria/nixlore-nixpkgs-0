From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfce4-session: enable strictDeps
Date: Thu, 16 Apr 2026 10:21:26 +0000
Message-ID: <510550.patch.ecbfb55dcc99@nixpkgs.nixlore.dev>
In-Reply-To: <510550@nixpkgs.nixlore.dev>
References: <510550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510550/commits/ecbfb55dcc993cda2d6dcdf8cde68acabc79a975
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xf/xfce4-session/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xf/xfce4-session/package.nix b/pkgs/by-name/xf/xfce4-session/package.nix
index 01de6eb316e4..453da3ff08ab 100644
--- a/pkgs/by-name/xf/xfce4-session/package.nix
+++ b/pkgs/by-name/xf/xfce4-session/package.nix
@@ -7,6 +7,7 @@
   xfce4-dev-tools,
   wrapGAppsHook3,
   polkit,
+  bashNonInteractive,
   xfce4-exo,
   libxfce4util,
   libxfce4ui,
@@ -37,9 +38,11 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     xfce4-dev-tools
     wrapGAppsHook3
+    iceauth
   ];
 
   buildInputs = [
+    bashNonInteractive
     xfce4-exo
     gtk3
     gtk-layer-shell
@@ -50,9 +53,10 @@ stdenv.mkDerivation (finalAttrs: {
     libwnck
     xfconf
     polkit
-    iceauth
   ];
 
+  strictDeps = true;
+
   configureFlags = [
     "--enable-maintainer-mode"
     "--with-xsession-prefix=${placeholder "out"}"
