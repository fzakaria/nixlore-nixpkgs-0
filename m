From: "WitteShadovv" <contact@witteshadovv.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] portmaster: keep the desktop app where the core expects it
Date: Mon, 19 Oct 2026 13:09:35 +0000
Message-ID: <575990.patch.1d6a7f071bf5@nixpkgs.nixlore.dev>
In-Reply-To: <575990@nixpkgs.nixlore.dev>
References: <575990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575990/commits/1d6a7f071bf565b17302f45185cb210c2ed3eab3
X-GitHub-Login: WitteShadovv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

portmaster-core recognises its own UI by the exact path
<bin-dir>/portmaster and then applies the special
"Portmaster User Interface" profile to it. wrapGApp replaced that file
with a wrapper, so the running UI was .portmaster-wrapped and got a
normal app profile instead.

Keep the real executable at lib/portmaster/portmaster and put the
wrapper into bin/.

Assisted-by: OpenCode (Claude Opus 5.5)
---
 pkgs/by-name/po/portmaster/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/po/portmaster/package.nix b/pkgs/by-name/po/portmaster/package.nix
index 7510f3b12fe6..123fc72fb20f 100644
--- a/pkgs/by-name/po/portmaster/package.nix
+++ b/pkgs/by-name/po/portmaster/package.nix
@@ -230,8 +230,10 @@ buildGoModule (finalAttrs: {
     substituteInPlace "$out/share/applications/portmaster.desktop" \
       --replace-fail 'Exec=portmaster' "Exec=$out/bin/portmaster"
 
-    wrapGApp "$out/lib/portmaster/portmaster"
-    ln -s ../lib/portmaster/portmaster "$out/bin/portmaster"
+    # portmaster-core recognises its UI by the exact path <bin-dir>/portmaster,
+    # so the real executable stays there and the wrapper goes to bin/.
+    makeWrapper "$out/lib/portmaster/portmaster" "$out/bin/portmaster" \
+      --inherit-argv0 "''${gappsWrapperArgs[@]}"
 
     makeWrapper "$out/lib/portmaster/portmaster-core" "$out/bin/portmaster-core" \
       --prefix PATH : ${
@@ -243,7 +245,7 @@ buildGoModule (finalAttrs: {
       }
   '';
 
-  # The desktop executable is wrapped explicitly in its non-standard location.
+  # The desktop executable is wrapped explicitly in preFixup.
   dontWrapGApps = true;
 
   doInstallCheck = true;
@@ -257,10 +259,10 @@ buildGoModule (finalAttrs: {
     ${lib.getExe unzip} -Z1 $out/lib/portmaster/portmaster.zip | grep -Fx index.html
     ${lib.getExe unzip} -Z1 $out/lib/portmaster/assets.zip | grep -q '^img/flags/'
     ! ${lib.getExe unzip} -Z1 $out/lib/portmaster/assets.zip | grep -q '^data/'
-    test -x $out/lib/portmaster/.portmaster-wrapped
+    test -x $out/lib/portmaster/portmaster
     grep -aF \
       '${libayatana-appindicator}/lib/libayatana-appindicator3.so.1' \
-      $out/lib/portmaster/.portmaster-wrapped
+      $out/lib/portmaster/portmaster
 
     runHook postInstallCheck
   '';
