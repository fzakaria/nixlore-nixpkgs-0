From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pantheon.switchboard-with-plugs: enable strictDeps
Date: Tue, 27 Jan 2026 03:06:48 +0000
Message-ID: <484270.patch.6a5470f4a0b2@nixpkgs.nixlore.dev>
In-Reply-To: <484270@nixpkgs.nixlore.dev>
References: <484270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484270/commits/6a5470f4a0b2cd62fa68a5d9f774166da3b6a388
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/pantheon/apps/switchboard/wrapper.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/desktops/pantheon/apps/switchboard/wrapper.nix b/pkgs/desktops/pantheon/apps/switchboard/wrapper.nix
index b4f06ce9cfa3..4d3753946bcc 100644
--- a/pkgs/desktops/pantheon/apps/switchboard/wrapper.nix
+++ b/pkgs/desktops/pantheon/apps/switchboard/wrapper.nix
@@ -36,6 +36,7 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [
     glib
+    lndir
     wrapGAppsHook4
   ];
 
@@ -47,11 +48,12 @@ stdenv.mkDerivation {
 
   preferLocalBuild = true;
   allowSubstitutes = false;
+  strictDeps = true;
 
   installPhase = ''
     mkdir -p $out
     for i in $(cat $pathsPath); do
-      ${lndir}/bin/lndir -silent $i $out
+      lndir -silent $i $out
     done
 
     dbus_file="share/dbus-1/services/io.elementary.settings.service"
