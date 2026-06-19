From: =?utf-8?q?Samu_N=C3=A9meth?= <nemeth.samu.0202@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.qtile: reference executable with full path in desktop file
Date: Fri, 19 Jun 2026 20:12:40 +0000
Message-ID: <533413.patch.570477aae10b@nixpkgs.nixlore.dev>
In-Reply-To: <533413@nixpkgs.nixlore.dev>
References: <533413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533413/commits/570477aae10b005ebb80bc169d5f378bafafb9d4
X-GitHub-Login: samunemeth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Newer versions of Qtile will likely change the reference to the
executable from `qtile` to `/usr/bin/qtile`. This change is breaking
for the nix package. A substitution for a full path is carried out
for these references. This makes the desktop files more robust in
general as well.
---
 pkgs/development/python-modules/qtile/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/qtile/default.nix b/pkgs/development/python-modules/qtile/default.nix
index d096c7a57165..8b2c120f3c4d 100644
--- a/pkgs/development/python-modules/qtile/default.nix
+++ b/pkgs/development/python-modules/qtile/default.nix
@@ -205,7 +205,11 @@ buildPythonPackage (finalAttrs: {
 
   postInstall = ''
     install resources/qtile.desktop -Dt $out/share/xsessions
+    substituteInPlace $out/share/xsessions/qtile.desktop \
+      --replace-quiet /usr/bin/qtile $out/bin/qtile
     install resources/qtile-wayland.desktop -Dt $out/share/wayland-sessions
+    substituteInPlace $out/share/wayland-sessions/qtile-wayland.desktop \
+      --replace-quiet /usr/bin/qtile $out/bin/qtile
   '';
 
   meta = {
