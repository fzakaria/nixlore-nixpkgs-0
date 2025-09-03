From: "Flokkq" <webcla21@htl-kaindorf.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] timr-tui: init at 1.4.0
Date: Wed, 03 Sep 2025 19:21:25 +0000
Message-ID: <439946.patch.7c26fed0db97@nixpkgs.nixlore.dev>
In-Reply-To: <439946@nixpkgs.nixlore.dev>
References: <439946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439946/commits/7c26fed0db976af5cdc8643e147b4671b587a1e3
X-GitHub-Login: Flokkq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/timr-tui/package.nix | 49 ++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/ti/timr-tui/package.nix

diff --git a/pkgs/by-name/ti/timr-tui/package.nix b/pkgs/by-name/ti/timr-tui/package.nix
new file mode 100644
index 000000000000..f219aafdfc4c
--- /dev/null
+++ b/pkgs/by-name/ti/timr-tui/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  alsa-lib-with-plugins,
+  alsa-plugins,
+  pipewire,
+  enableSound ? false,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "timr-tui";
+  version = "1.4.0";
+
+  src = fetchFromGitHub {
+    owner = "sectore";
+    repo = "timr-tui";
+    rev = "v${version}";
+    hash = "sha256-fzYrC7btI7o0NpX39FuYEBiZzP2ndgYZ9oys9T5PiTg=";
+  };
+
+  cargoHash = "sha256-3g86/+b1hpxphbxLYnx7Q/3P4QsRverTsOKPWWeAaXI=";
+
+  # Enable upstream "sound" feature when requested
+  buildFeatures = lib.optionals enableSound [ "sound" ];
+
+  nativeBuildInputs = lib.optionals (enableSound && stdenv.isLinux) [ pkg-config ];
+
+  # Runtime/FFI deps for the sound feature (Linux)
+  buildInputs = lib.optionals (enableSound && stdenv.isLinux) [
+    (alsa-lib-with-plugins.override {
+      plugins = [
+        alsa-plugins
+        pipewire
+      ];
+    })
+  ];
+
+  meta = with lib; {
+    description = "TUI to organize your time: Pomodoro, Countdown, Timer.";
+    homepage = "https://github.com/sectore/timr-tui";
+    changelog = "https://github.com/sectore/timr-tui/releases/tag/v${version}";
+    license = licenses.mit;
+    mainProgram = "timr-tui";
+    maintainers = with maintainers; [ flokkq ];
+    platforms = platforms.unix;
+  };
+}
