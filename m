From: "r0chd" <oskarrochowiak@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] polkit: add useConsoleKit option for session tracking
Date: Thu, 09 Jul 2026 10:37:21 +0000
Message-ID: <539942.patch.6df9f7f335a2@nixpkgs.nixlore.dev>
In-Reply-To: <539942@nixpkgs.nixlore.dev>
References: <539942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539942/commits/6df9f7f335a2e4f785537c6152923caa4e1f6664
X-GitHub-Login: r0chd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/polkit/package.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/polkit/package.nix b/pkgs/by-name/po/polkit/package.nix
index b9d106f3380c..f0ada9147f68 100644
--- a/pkgs/by-name/po/polkit/package.nix
+++ b/pkgs/by-name/po/polkit/package.nix
@@ -21,6 +21,7 @@
   docbook_xml_dtd_412,
   gtk-doc,
   coreutils,
+  useConsoleKit ? false,
   useSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdMinimal,
   systemdMinimal,
   elogind,
@@ -43,6 +44,8 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "polkit";
   version = "127";
 
+  disallowedReferences = lib.optional useConsoleKit systemdMinimal;
+
   outputs = [
     "bin"
     "dev"
@@ -94,7 +97,7 @@ stdenv.mkDerivation (finalAttrs: {
     dbus
     duktape
   ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
+  ++ lib.optionals (stdenv.hostPlatform.isLinux && !useConsoleKit) [
     # On Linux, fall back to elogind when systemd support is off.
     (if useSystemd then systemdMinimal else elogind)
   ];
@@ -145,7 +148,14 @@ stdenv.mkDerivation (finalAttrs: {
     "-Dsystemdsystemunitdir=${placeholder "out"}/lib/systemd/system"
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
-    "-Dsession_tracking=${if useSystemd then "logind" else "elogind"}"
+    "-Dsession_tracking=${
+      if useSystemd then
+        "logind"
+      else if useConsoleKit then
+        "ConsoleKit"
+      else
+        "elogind"
+    }"
   ];
 
   inherit doCheck;
