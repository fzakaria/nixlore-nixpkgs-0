From: "Yannick Monjeamb" <yannick.monjeamb@rwth-aachen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webex: wrap binary to prevent self-updating
Date: Sun, 29 Nov 2026 00:21:05 +0000
Message-ID: <594807.patch.1960a64e7c22@nixpkgs.nixlore.dev>
In-Reply-To: <594807@nixpkgs.nixlore.dev>
References: <594807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594807/commits/1960a64e7c22cd3d21f2fddfceece2bcacd882d9
X-GitHub-Login: 0xYAMN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/webex/package.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/we/webex/package.nix b/pkgs/by-name/we/webex/package.nix
index 52cb802ffb3c..bcb7feacf6dd 100644
--- a/pkgs/by-name/we/webex/package.nix
+++ b/pkgs/by-name/we/webex/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   writeScript,
+  runtimeShell,
   stdenv,
   fetchurl,
   alsa-lib,
@@ -153,10 +154,20 @@ stdenv.mkDerivation rec {
     mkdir -p "$out/bin" "$out/share/applications"
     cp -r opt "$out"
 
-    ln -s "$out/opt/Webex/bin/CiscoCollabHost" "$out/bin/webex"
+    # Wrap Webex to prevent selfupdate
+    cat > "$out/bin/webex" <<EOF
+    #!${runtimeShell}
+    launcher="\''${HOME:?}/.local/share/WebexLauncher"
+    rm -rf "\$launcher"/libWebexVersionSelector.so "\$launcher"/lib "\$launcher"/[0-9]*_*
+    exec $out/opt/Webex/bin/CiscoCollabHost "\$@"
+    EOF
     chmod +x $out/bin/webex
 
     mv "$out/opt/Webex/bin/webex.desktop" "$out/share/applications/webex.desktop"
+
+    # Launch through wrapper
+    substituteInPlace "$out/share/applications/webex.desktop" \
+      --replace-fail "$out/opt/Webex/bin/CiscoCollabHost" "$out/bin/webex"
   '';
 
   passthru.updateScript = writeScript "webex-update-script" ''
