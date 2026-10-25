From: "Ludovic Vanasse" <mail@ludovicvanasse.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] tracecompass: keep launcher creation in installPhase
Date: Sun, 25 Oct 2026 17:07:41 +0000
Message-ID: <578901.patch.0c01f8a33f77@nixpkgs.nixlore.dev>
In-Reply-To: <578901@nixpkgs.nixlore.dev>
References: <578901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578901/commits/0c01f8a33f7718eb3c016a4ee44546245e5933ec
X-GitHub-Login: lvanasse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Create the shell launcher during installation, then add the GApps
environment in preFixup. This preserves the installPhase insertion point
used by #577599 while keeping the GSettings smoke check working.

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/tr/tracecompass/package.nix | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/tr/tracecompass/package.nix b/pkgs/by-name/tr/tracecompass/package.nix
index e2003f29896a..8f562aa20245 100644
--- a/pkgs/by-name/tr/tracecompass/package.nix
+++ b/pkgs/by-name/tr/tracecompass/package.nix
@@ -78,8 +78,19 @@ stdenv.mkDerivation (finalAttrs: rec {
   dontWrapGApps = true;
 
   preFixup = ''
+    wrapProgramShell $out/bin/tracecompass "''${gappsWrapperArgs[@]}"
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp -r . $out/trace-compass
+
+    patchelf --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" $out/trace-compass/tracecompass
+
+    mkdir -p $out/bin
     makeShellWrapper $out/trace-compass/tracecompass $out/bin/tracecompass \
-      "''${gappsWrapperArgs[@]}" \
       --prefix PATH : ${lib.makeBinPath [ jdk21 ]} \
       --set JAVA_HOME ${jdk21} \
       --prefix LD_LIBRARY_PATH : ${
@@ -99,17 +110,6 @@ stdenv.mkDerivation (finalAttrs: rec {
       --run 'if [[ " $* " != *" -configuration "* ]]; then
          set -- -configuration "$HOME/.tracecompass/${version}/configuration" "$@"
        fi'
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out
-    cp -r . $out/trace-compass
-
-    patchelf --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" $out/trace-compass/tracecompass
-
-    mkdir -p $out/bin
 
     mkdir -p $out/share/applications
     cp ${desktopItem}/share/applications/* $out/share/applications
