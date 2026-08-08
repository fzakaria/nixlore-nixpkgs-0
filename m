From: "bindusara-reddy" <bindusara1252001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] quill-linux: init at 0.2.0
Date: Sat, 08 Aug 2026 10:54:19 +0000
Message-ID: <550454.patch.baaa47a32135@nixpkgs.nixlore.dev>
In-Reply-To: <550454@nixpkgs.nixlore.dev>
References: <550454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550454/commits/baaa47a32135d631a278af7bdd0cdadfeaf2478c
X-GitHub-Login: bindusara-reddy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Claude Opus 5 (1M context) <noreply@anthropic.com>
---
 pkgs/by-name/qu/quill-linux/package.nix | 80 +++++++++++++++++++++++++
 1 file changed, 80 insertions(+)
 create mode 100644 pkgs/by-name/qu/quill-linux/package.nix

diff --git a/pkgs/by-name/qu/quill-linux/package.nix b/pkgs/by-name/qu/quill-linux/package.nix
new file mode 100644
index 000000000000..a33473b67bc2
--- /dev/null
+++ b/pkgs/by-name/qu/quill-linux/package.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  makeWrapper,
+  bash,
+  coreutils,
+  util-linux,
+  findutils,
+  gnused,
+  jq,
+  curl,
+  pulseaudio,
+  python3,
+  systemd,
+  whisper-cpp,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "quill-linux";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "bindusara-reddy";
+    repo = "quill-linux";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-OvvwXAPgF9jmkQ1Ez1t2/gvVp1i/MtiMaNi/VKqBmmg=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 quill $out/bin/quill
+    install -Dm644 share/applications/quill.desktop \
+      $out/share/applications/quill.desktop
+
+    wrapProgram $out/bin/quill \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          bash
+          coreutils
+          util-linux
+          findutils
+          gnused
+          jq
+          curl
+          pulseaudio
+          (python3.withPackages (ps: [ ps.sherpa-onnx ]))
+          systemd
+          whisper-cpp
+        ]
+      }
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Minimal local meeting recorder and transcriber (PipeWire + Parakeet TDT)";
+    longDescription = ''
+      quill records the microphone and system audio as two separate tracks via
+      PipeWire's PulseAudio layer, transcribes both locally with NVIDIA
+      Parakeet TDT 0.6B v3 through whisper.cpp's parakeet-cli, splits each
+      track by voice with sherpa-onnx speaker diarization, and writes a
+      speaker-tagged (me/them-1/them-2/...) transcript. Audio is deleted after
+      successful transcription. Override whisper-cpp with whisper-cpp-vulkan
+      for GPU transcription.
+    '';
+    homepage = "https://github.com/bindusara-reddy/quill-linux";
+    changelog = "https://github.com/bindusara-reddy/quill-linux/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    mainProgram = "quill";
+    maintainers = with lib.maintainers; [ bindusara-reddy ];
+  };
+})
