From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] gpclient: don't install .desktop on darwin
Date: Sun, 14 Dec 2025 18:45:12 +0000
Message-ID: <470816.patch.9c3a8dcab5f3@nixpkgs.nixlore.dev>
In-Reply-To: <470816@nixpkgs.nixlore.dev>
References: <470816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470816/commits/9c3a8dcab5f3422b33ec5eaa199e8def71cf4c5e
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpclient/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gp/gpclient/package.nix b/pkgs/by-name/gp/gpclient/package.nix
index 2375fdaadf98..14c334bb4a5e 100644
--- a/pkgs/by-name/gp/gpclient/package.nix
+++ b/pkgs/by-name/gp/gpclient/package.nix
@@ -1,6 +1,8 @@
 {
+  lib,
   rustPlatform,
   glib-networking,
+  stdenv,
   gpauth,
   makeWrapper,
   autoconf,
@@ -69,7 +71,7 @@ rustPlatform.buildRustPackage {
       --replace-fail /usr/bin/gpclient gpclient
   '';
 
-  postInstall = ''
+  postInstall = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
     mkdir -p $out/share/applications
     cp packaging/files/usr/share/applications/gpgui.desktop $out/share/applications/gpgui.desktop
   '';
