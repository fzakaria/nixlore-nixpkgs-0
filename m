From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cisco-packet-tracer_9: make version fields overridable
Date: Sat, 21 Nov 2026 14:40:16 +0000
Message-ID: <591343.patch.d656ae02af2b@nixpkgs.nixlore.dev>
In-Reply-To: <591343@nixpkgs.nixlore.dev>
References: <591343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591343/commits/d656ae02af2bdc743567b701db821c8e8d060c30
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/cisco-packet-tracer_9/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ci/cisco-packet-tracer_9/package.nix b/pkgs/by-name/ci/cisco-packet-tracer_9/package.nix
index d390fbe41ac3..ffd0690e87c3 100644
--- a/pkgs/by-name/ci/cisco-packet-tracer_9/package.nix
+++ b/pkgs/by-name/ci/cisco-packet-tracer_9/package.nix
@@ -58,8 +58,8 @@ appimageTools.wrapType2 (finalAttrs: {
   extraInstallCommands = ''
     mv $out/bin/cisco-packet-tracer $out/bin/packettracer9
 
-    install -Dm444 ${finalAttrs.contents}/CiscoPacketTracer-9.0.1.desktop $out/share/applications/cisco-packet-tracer-9.desktop
-    install -Dm444 ${finalAttrs.contents}/CiscoPacketTracerPtsa-9.0.1.desktop $out/share/applications/cisco-packet-tracer-ptsa-9.desktop
+    install -Dm444 ${finalAttrs.contents}/CiscoPacketTracer-${finalAttrs.version}.desktop $out/share/applications/cisco-packet-tracer-9.desktop
+    install -Dm444 ${finalAttrs.contents}/CiscoPacketTracerPtsa-${finalAttrs.version}.desktop $out/share/applications/cisco-packet-tracer-ptsa-9.desktop
     substituteInPlace $out/share/applications/* \
       --replace-fail "Exec=@EXEC_PATH@" "Exec=packettracer9" \
       --replace-fail "Icon=app" "Icon=cisco-packet-tracer-9"
