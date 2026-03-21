From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linum: init at 1.0.7
Date: Sat, 21 Mar 2026 07:26:11 +0000
Message-ID: <501867.patch.dea31b9d2c04@nixpkgs.nixlore.dev>
In-Reply-To: <501867@nixpkgs.nixlore.dev>
References: <501867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501867/commits/dea31b9d2c04b9eeb8f458ce6a2af557b53c02bf
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linum/package.nix | 60 +++++++++++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/li/linum/package.nix

diff --git a/pkgs/by-name/li/linum/package.nix b/pkgs/by-name/li/linum/package.nix
new file mode 100644
index 000000000000..731443bc94da
--- /dev/null
+++ b/pkgs/by-name/li/linum/package.nix
@@ -0,0 +1,60 @@
+{
+  alsa-lib,
+  fetchFromGitea,
+  lib,
+  libpulseaudio,
+  stdenv,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "linum";
+  version = "1.0.7";
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "oxetene";
+    repo = "linum";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-vqWeCtLxX9a63oQunePhv4ZMXIj3MlPKuAYFts0REzg=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D linum $out/bin/${finalAttrs.meta.mainProgram}
+
+    runHook postInstall
+  '';
+
+  # Miniaudio loads its playback backends with dlopen at runtime
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    patchelf --add-rpath ${
+      lib.makeLibraryPath [
+        alsa-lib
+        libpulseaudio
+      ]
+    } $out/bin/${finalAttrs.meta.mainProgram}
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Simple musical notation and synthesizer";
+    longDescription = ''
+      Linum is a minimalist musical notation system paired with an
+      audio synthesizer.  It aims to provide the simplest, most
+      compact way to write music in a textual format, making it ideal
+      for quick drafting of melodies or transcription of existing
+      pieces.  Through the use of numbers to represent notes, Linum
+      also supports unconventional tunings and microtonal music.
+    '';
+    homepage = "https://linum-notation.org";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "linum";
+    platforms = lib.platforms.unix;
+  };
+})
