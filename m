From: "Nikita Rudenko" <rudenkornk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ibus-with-plugins: support generating XKB engines from custom rules
Date: Wed, 09 Dec 2026 22:45:00 +0000
Message-ID: <600069.patch.3194c8f8779f@nixpkgs.nixlore.dev>
In-Reply-To: <600069@nixpkgs.nixlore.dev>
References: <600069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600069/commits/3194c8f8779f1c67d30a47b421561e6ae9023cf9
X-GitHub-Login: rudenkornk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ib/ibus-with-plugins/package.nix | 20 +++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ib/ibus-with-plugins/package.nix b/pkgs/by-name/ib/ibus-with-plugins/package.nix
index 0166fa777d70..0b932926fd25 100644
--- a/pkgs/by-name/ib/ibus-with-plugins/package.nix
+++ b/pkgs/by-name/ib/ibus-with-plugins/package.nix
@@ -5,10 +5,25 @@
   dconf,
   hicolor-icon-theme,
   ibus,
+  isocodes,
   librsvg,
+  python3,
   plugins ? [ ],
+  xkbRules ? null,
 }:
 
+let
+  generateSimpleXml = lib.optionalString (xkbRules != null) ''
+    unlink "$out/share/ibus/component/simple.xml"
+    ${python3.pythonOnBuildForHost.interpreter} ${ibus.src}/engine/gensimple.py \
+        --input=${lib.escapeShellArg xkbRules} \
+        --output="$out/share/ibus/component/simple.xml" \
+        --iso-path=${isocodes}/share/xml/iso-codes/iso_639.xml \
+        --exec-path=${ibus}/libexec/ibus-engine-simple \
+        --version=${lib.getVersion ibus} \
+        --first-language
+  '';
+in
 buildEnv {
   name = "ibus-with-plugins-" + lib.getVersion ibus;
 
@@ -25,7 +40,8 @@ buildEnv {
     "/share/dbus-1/services"
     "/share/systemd/user"
     "/share/systemd/user/gnome-session.target.wants"
-  ];
+  ]
+  ++ lib.optional (xkbRules != null) "/share/ibus/component";
 
   nativeBuildInputs = [
     makeWrapper
@@ -33,7 +49,7 @@ buildEnv {
 
   buildInputs = [ ibus ] ++ plugins;
 
-  postBuild = ''
+  postBuild = generateSimpleXml + ''
     for prog in ibus; do
         wrapProgram "$out/bin/$prog" \
           --set GDK_PIXBUF_MODULE_FILE ${librsvg.out}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache \
