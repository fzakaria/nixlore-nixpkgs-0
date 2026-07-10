From: "kayoubi13" <gitea@foss-daily.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] equibop: fix missing pipewire, libpulseaudio and glib libraries at runtime
Date: Fri, 10 Jul 2026 10:55:30 +0000
Message-ID: <540279.patch.0a0498be94c5@nixpkgs.nixlore.dev>
In-Reply-To: <540279@nixpkgs.nixlore.dev>
References: <540279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540279/commits/0a0498be94c546832905c4165a84413b2fc6e805
X-GitHub-Login: kayoubi13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/eq/equibop/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/eq/equibop/package.nix b/pkgs/by-name/eq/equibop/package.nix
index 74a2ed33ed2d..34ebddb27550 100644
--- a/pkgs/by-name/eq/equibop/package.nix
+++ b/pkgs/by-name/eq/equibop/package.nix
@@ -14,6 +14,7 @@
   autoPatchelfHook,
   bun,
   nodejs,
+  glib,
   withTTS ? true,
   withMiddleClickScroll ? false,
 }:
@@ -130,6 +131,14 @@ stdenv.mkDerivation (finalAttrs: {
   postFixup = ''
     makeWrapper ${electron}/bin/electron $out/bin/equibop \
       --add-flags $out/opt/Equibop/resources/app.asar \
+      --prefix LD_LIBRARY_PATH : ${
+        lib.makeLibraryPath [
+          (lib.getLib stdenv.cc.cc)
+          pipewire
+          libpulseaudio
+          glib
+        ]
+      } \
       ${lib.optionalString withTTS ''
         --run 'if [[ "''${NIXOS_SPEECH:-default}" != "False" ]]; then NIXOS_SPEECH=True; else unset NIXOS_SPEECH; fi' \
         --add-flags "\''${NIXOS_SPEECH:+--enable-speech-dispatcher}" \
