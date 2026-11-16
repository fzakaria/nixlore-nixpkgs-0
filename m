From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] dyalog: start mapl from bin/dyalog like upstream
Date: Mon, 16 Nov 2026 13:01:20 +0000
Message-ID: <589001.patch.66eb130c3744@nixpkgs.nixlore.dev>
In-Reply-To: <589001@nixpkgs.nixlore.dev>
References: <589001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589001/commits/66eb130c37440e139c5577d08a6747b89f61e4ff
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream's /usr/bin/dyalog points to mapl, which creates and reads the
user configuration in ~/.dyalog, writes the session log, exports
DYALOG_SERIAL from ~/.dyalog/serial, sets AUTO_PW, disables CEF without
a display and handles -rt/-bg/-kbd. bin/dyalog ran the interpreter
directly and skipped all of that.

dyalogscript keeps starting the interpreter directly, as upstream's
does, through a wrapper in libexec with the same environment.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/dy/dyalog/package.nix | 24 ++++++++++++++++++++++--
 1 file changed, 22 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dy/dyalog/package.nix b/pkgs/by-name/dy/dyalog/package.nix
index 270c1132acde..f77b96ce637d 100644
--- a/pkgs/by-name/dy/dyalog/package.nix
+++ b/pkgs/by-name/dy/dyalog/package.nix
@@ -7,7 +7,9 @@
   acceptLicense ? config.dyalog.acceptLicense or false,
 
   autoPatchelfHook,
+  coreutils,
   dpkg,
+  gnused,
   makeWrapper,
   ncurses5,
 
@@ -35,6 +37,15 @@ let
 
   makeWrapperArgs = lib.optional dotnetSupport "--set DOTNET_ROOT ${dotnetCorePackages.runtime_10_0}/share/dotnet";
 
+  maplWrapperArgs = makeWrapperArgs ++ [
+    "--suffix PATH : ${
+      lib.makeBinPath [
+        coreutils
+        gnused
+      ]
+    }"
+  ];
+
   licenseUrl = "https://www.dyalog.com/uploads/documents/Developer_Software_Licence.pdf";
 
   licenseDisclaimer = ''
@@ -168,14 +179,17 @@ stdenv.mkDerivation (finalAttrs: {
     install -Dm644 dyalog.desktop -t $out/share/applications
     install -Dm644 fonts/*.ttf -t $out/share/fonts/truetype
 
+    # Like upstream's /usr/bin/dyalog: mapl reads ~/.dyalog and the serial, and handles -rt/-bg/-kbd
     for exec in "dyalog" "mapl"; do
-        makeWrapper ${dyalogHome}/$exec $out/bin/$exec ${toString makeWrapperArgs}
+        makeWrapper ${dyalogHome}/mapl $out/bin/$exec ${toString maplWrapperArgs}
     done
 
+    # Upstream's dyalogscript starts the interpreter directly, not through mapl
+    makeWrapper ${dyalogHome}/dyalog $out/libexec/dyalog/dyalog ${toString makeWrapperArgs}
     install -Dm755 scriptbin/dyalogscript $out/bin/dyalogscript
     substituteInPlace $out/bin/dyalogscript \
         --replace-fail 'INSTALLDIR="/opt/mdyalog/${finalAttrs.shortVersion}/64/unicode"' "INSTALLDIR=\"${dyalogHome}\"" \
-        --replace-fail ': ''${SCRIPTDIR:=$INSTALLDIR}' "SCRIPTDIR=\"$out/bin\""
+        --replace-fail ': ''${SCRIPTDIR:=$INSTALLDIR}' "SCRIPTDIR=\"$out/libexec/dyalog\""
 
     runHook postInstall
   '';
@@ -214,6 +228,12 @@ stdenv.mkDerivation (finalAttrs: {
 
     check 55 '⎕←+/⍳10'
     check 0 "'DRC'⎕CY'conga'" "⎕←⊃DRC.Init'''"
+
+    echo '⎕←+/⍳10' > mapl.apls
+    if [[ "$($out/bin/dyalog -script mapl.apls | tr '\r' '\n')" != 55 || ! -s $HOME/.dyalog/dyalog.dcfg ]]; then
+      echo "bin/dyalog did not run through mapl"
+      exit 1
+    fi
   ''
   + lib.optionalString dotnetSupport ''
     check 1 "⎕USING←'System'" '⎕←2000<DateTime.Now.Year'
