From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sway-audio-idel-inhibit: init at 0.2.0
Date: Sat, 27 Sep 2025 02:35:04 +0000
Message-ID: <446517.patch.493f95187998@nixpkgs.nixlore.dev>
In-Reply-To: <446517@nixpkgs.nixlore.dev>
References: <446517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446517/commits/493f95187998d31fa62461b0c6e145e2fa2fa359
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sw/sway-audio-idel-inhibit/package.nix    | 52 +++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/sw/sway-audio-idel-inhibit/package.nix

diff --git a/pkgs/by-name/sw/sway-audio-idel-inhibit/package.nix b/pkgs/by-name/sw/sway-audio-idel-inhibit/package.nix
new file mode 100644
index 000000000000..aeafeb70e43b
--- /dev/null
+++ b/pkgs/by-name/sw/sway-audio-idel-inhibit/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  systemd,
+  libpulseaudio,
+  swaynotificationcenter,
+  swaysettings,
+  withSwayIntegration ? false,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sway-audio-idle-inhibit";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "ErikReider";
+    repo = "SwayAudioIdleInhibit";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-AIK/2CPXWie72quzCcofZMQ7OVsggNm2Cq9PBJXKyhw=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    systemd
+    libpulseaudio
+  ]
+  ++ lib.optionals withSwayIntegration [
+    swaynotificationcenter
+    swaysettings
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Prevents swayidle from sleeping while any application is outputting or receiving audio";
+    homepage = "https://github.com/ErikReider/SwayAudioIdleInhibit";
+    mainProgram = "sway-audio-idle-inhibit";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ lonerOrz ];
+  };
+})
