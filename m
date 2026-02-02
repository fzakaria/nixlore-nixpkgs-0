From: "William Fish" <william.michael.fish@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] variety: install missing icon to hicolor icon theme
Date: Mon, 02 Feb 2026 15:08:04 +0000
Message-ID: <486304.patch.006b8ea7accb@nixpkgs.nixlore.dev>
In-Reply-To: <486304@nixpkgs.nixlore.dev>
References: <486304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486304/commits/006b8ea7accb818a0bc21bf238dc2f54abc589f8
X-GitHub-Login: willfish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/variety/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/va/variety/package.nix b/pkgs/by-name/va/variety/package.nix
index 76f45e9f8017..702c78588b37 100644
--- a/pkgs/by-name/va/variety/package.nix
+++ b/pkgs/by-name/va/variety/package.nix
@@ -92,6 +92,9 @@ python3Packages.buildPythonApplication rec {
   postInstall = ''
     mkdir -p $out/share/applications
     intltool-merge --desktop-style po variety.desktop.in $out/share/applications/variety.desktop
+
+    mkdir -p $out/share/icons/hicolor/scalable/apps
+    cp variety/data/icons/scalable/apps/variety.svg $out/share/icons/hicolor/scalable/apps/variety.svg
   '';
 
   pythonImportsCheck = [ "variety" ];
