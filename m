From: "Andrew Zhukov" <voland62@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vital: add a headless loader install check
Date: Tue, 10 Nov 2026 16:49:48 +0000
Message-ID: <586250.patch.42f6d3426f35@nixpkgs.nixlore.dev>
In-Reply-To: <586250@nixpkgs.nixlore.dev>
References: <586250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586250/commits/42f6d3426f35958cd04f57b905f2444a8f599670
X-GitHub-Login: voland62
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ELF fixup can succeed while leaving the standalone executable unable to
start. This was reproduced with patchelf 0.19.2 on an affected Nixpkgs
revision, where the loader faults while writing DT_DEBUG before main.

Exercise the actual executable's interpreter with --list after fixup.
This catches startup regressions without requiring a display, an audio
device, or user configuration. Only run it when the build platform can
execute host binaries.

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/vi/vital/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/vi/vital/package.nix b/pkgs/by-name/vi/vital/package.nix
index ed5b25e06021..8bee25d78de3 100644
--- a/pkgs/by-name/vi/vital/package.nix
+++ b/pkgs/by-name/vi/vital/package.nix
@@ -97,6 +97,17 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    # Exercise the loader without opening a display or reading user settings.
+    binary="$out/bin/.Vital-wrapped"
+    "$(patchelf --print-interpreter "$binary")" --list "$binary" > /dev/null
+
+    runHook postInstallCheck
+  '';
+
   meta = {
     description = "Spectral warping wavetable synth";
     homepage = "https://vital.audio/";
