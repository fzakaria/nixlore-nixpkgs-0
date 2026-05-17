From: "Lars W. Andersen" <lars@factus.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixpkgs#whisper-dictate: init at 0.2.23
Date: Sun, 17 May 2026 11:45:19 +0000
Message-ID: <521229.patch.c29aa85681c5@nixpkgs.nixlore.dev>
In-Reply-To: <521229@nixpkgs.nixlore.dev>
References: <521229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521229/commits/c29aa85681c5f88a0e6d206c90f5402b54ec05f1
X-GitHub-Login: Larswa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whisper-dictate/package.nix | 62 +++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/wh/whisper-dictate/package.nix

diff --git a/pkgs/by-name/wh/whisper-dictate/package.nix b/pkgs/by-name/wh/whisper-dictate/package.nix
new file mode 100644
index 000000000000..4e8896a0ddd9
--- /dev/null
+++ b/pkgs/by-name/wh/whisper-dictate/package.nix
@@ -0,0 +1,62 @@
+{ lib
+, python3
+, makeWrapper
+, stdenv
+, fetchFromGitHub
+}:
+
+let
+  pythonEnv = python3.withPackages (ps: with ps; [
+    faster-whisper
+    requests
+    numpy
+    sounddevice
+    pynput
+    pyperclip
+  ] ++ lib.optionals stdenv.isLinux [
+    evdev
+    scipy
+  ]);
+
+in stdenv.mkDerivation (finalAttrs: {
+  pname   = "whisper-dictate";
+  version = "0.2.23";
+
+  src = fetchFromGitHub {
+    owner = "FactusConsulting";
+    repo  = "whisper-dictate";
+    rev   = "v${finalAttrs.version}";
+    hash  = "sha256-Y93fRQNO+VCc+GXltV672r0zdFuOJkN2zRpslSx7Q/4=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 voice_pi.py $out/lib/whisper-dictate/voice_pi.py
+
+    makeWrapper ${pythonEnv}/bin/python3 $out/bin/whisper-dictate \
+      --add-flags "$out/lib/whisper-dictate/voice_pi.py" \
+      --set VOICEPI_SKIP_SYSCHECK 1
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description  = "Local push-to-talk dictation using Whisper STT";
+    longDescription = ''
+      App-agnostic push-to-talk dictation. Hold a key, speak quietly but clearly,
+      release — the transcribed text is injected into whatever window has focus.
+      Whisper runs fully locally on your own machine; nothing leaves the box.
+    '';
+    homepage     = "https://github.com/FactusConsulting/whisper-dictate";
+    changelog    = "https://github.com/FactusConsulting/whisper-dictate/releases/tag/v${finalAttrs.version}";
+    license      = lib.licenses.mit;
+    maintainers  = with lib.maintainers; [ ];
+    platforms    = lib.platforms.unix;
+    mainProgram  = "whisper-dictate";
+  };
+})
