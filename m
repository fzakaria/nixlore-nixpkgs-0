From: "epwv" <281472559+epwv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] uncord: init at 0.75b
Date: Wed, 14 Oct 2026 16:46:56 +0000
Message-ID: <574061.patch.4a9c6a8a8eba@nixpkgs.nixlore.dev>
In-Reply-To: <574061@nixpkgs.nixlore.dev>
References: <574061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574061/commits/4a9c6a8a8ebaea57bb3fbe517f1e54a4445aec4f
X-GitHub-Login: owainxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/uncord/package.nix | 93 ++++++++++++++++++++++++++++++
 1 file changed, 93 insertions(+)
 create mode 100644 pkgs/by-name/un/uncord/package.nix

diff --git a/pkgs/by-name/un/uncord/package.nix b/pkgs/by-name/un/uncord/package.nix
new file mode 100644
index 000000000000..d6cb6e383fa6
--- /dev/null
+++ b/pkgs/by-name/un/uncord/package.nix
@@ -0,0 +1,93 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  chafa,
+  ffmpeg,
+  libopus,
+  mpv,
+  pipewire,
+  wl-clipboard,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "uncord";
+  version = "0.75b";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "epwv";
+    repo = "uncord";
+    tag = "v${version}";
+    hash = "sha256-dmX2YlZRWpkJ0IxNfiXXhZsJc6W1y5hn0bkhsZyffV8=";
+  };
+
+  build-system = [ python3Packages.setuptools ];
+
+  dependencies =
+    with python3Packages;
+    [
+      cryptography
+      davey
+      discord-py-self
+      jeepney
+      pillow
+      pynacl
+      rich
+      segno
+      textual
+      textual-image
+    ]
+    ++ discord-py-self.optional-dependencies.voice
+    ++ lib.optional (pythonAtLeast "3.13") audioop-lts;
+
+  # upstream pins discord.py-self to a git commit, which is packaged above
+  pythonRemoveDeps = [ "discord.py-self" ];
+  pythonRelaxDeps = [ "textual" ];
+
+  makeWrapperArgs = [
+    # after the system path so setcap wrappers such as programs.gpu-screen-recorder win
+    "--suffix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [
+      ffmpeg
+      mpv
+      pipewire
+      wl-clipboard
+    ])
+    "--set-default"
+    "UNCORD_FFMPEG"
+    (lib.getExe ffmpeg)
+    "--set-default"
+    "UNCORD_OPUS"
+    "${lib.getLib libopus}/lib/libopus.so.0"
+    "--set-default"
+    "UNCORD_CHAFA"
+    "${lib.getLib chafa}/lib/libchafa.so.0"
+  ];
+
+  postInstall = ''
+    install -Dm644 assets/icon.svg $out/share/icons/hicolor/scalable/apps/uncord.svg
+    install -Dm644 packaging/uncord.desktop $out/share/applications/uncord.desktop
+  '';
+
+  pythonImportsCheck = [
+    "uncord"
+    "uncord._native"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Discord client for the terminal with voice calls, inline images and screen sharing";
+    homepage = "https://github.com/epwv/uncord";
+    changelog = "https://github.com/epwv/uncord/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ epwv ];
+    mainProgram = "uncord";
+    platforms = lib.platforms.linux;
+  };
+}
