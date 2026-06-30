From: "Kieran Hannigan" <overyonderstudios@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] b-em: init at unstable-2026-06-30
Date: Tue, 30 Jun 2026 22:45:22 +0000
Message-ID: <537205.patch.157022561f14@nixpkgs.nixlore.dev>
In-Reply-To: <537205@nixpkgs.nixlore.dev>
References: <537205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537205/commits/157022561f14246d54b037d60daf3946d9fedcc5
X-GitHub-Login: KaiStarkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 pkgs/by-name/b-/b-em/package.nix | 56 ++++++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/b-/b-em/package.nix

diff --git a/pkgs/by-name/b-/b-em/package.nix b/pkgs/by-name/b-/b-em/package.nix
new file mode 100644
index 000000000000..ece6b8223c4c
--- /dev/null
+++ b/pkgs/by-name/b-/b-em/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  pkg-config,
+  allegro5,
+  alsa-lib,
+  jack2,
+  zlib,
+}:
+
+stdenv.mkDerivation {
+  pname = "b-em";
+  version = "unstable-2026-06-30";
+
+  src = fetchFromGitHub {
+    owner = "stardot";
+    repo = "b-em";
+    rev = "6018d5e91a097d0a6dc0aee95e0477845e12660c";
+    hash = "sha256-9X5zQZaGPiEEiGvjrk57264jBZNTgWT03amqpHIuVl8=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    allegro5
+    alsa-lib
+    jack2
+    zlib
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  enableParallelBuilding = true;
+
+  postInstall = ''
+    # The upstream install target copies optional ROM, disc, and tape images.
+    # Keep Nixpkgs output to the emulator and support files only.
+    rm -rf "$out/share/b-em/roms" "$out/share/b-em/discs" "$out/share/b-em/tapes"
+    install -Dm644 icon/b-em.svg "$out/share/icons/hicolor/scalable/apps/b-em.svg"
+  '';
+
+  meta = {
+    description = "BBC Micro emulator";
+    homepage = "https://github.com/stardot/b-em";
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "b-em";
+    maintainers = with lib.maintainers; [ kaistarkk ];
+    platforms = lib.platforms.linux;
+  };
+}
