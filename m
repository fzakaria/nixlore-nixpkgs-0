From: "Braian A. Diez" <bdiez19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octotype: init at 0.8.0
Date: Mon, 27 Oct 2025 22:55:38 +0000
Message-ID: <456312.patch.6305caae335a@nixpkgs.nixlore.dev>
In-Reply-To: <456312@nixpkgs.nixlore.dev>
References: <456312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456312/commits/6305caae335acb1e7466205aadb53bb9d6bceabd
X-GitHub-Login: linuxmobile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/octotype/package.nix | 50 ++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/oc/octotype/package.nix

diff --git a/pkgs/by-name/oc/octotype/package.nix b/pkgs/by-name/oc/octotype/package.nix
new file mode 100644
index 000000000000..7e75b9829e9d
--- /dev/null
+++ b/pkgs/by-name/oc/octotype/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  makeWrapper,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "octotype";
+  version = "0.8.0";
+  src = fetchFromGitHub {
+    owner = "mahlquistj";
+    repo = "octotype";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hP21kU6KuilV4T/eiBgSPu4bBccXbesFDTczuMZymDs=";
+  };
+  cargoHash = "sha256-V6IYjFRL2Ca9UDq3En9Y2cIVxjKsjlJQ5L5vHHshK7M=";
+
+  nativeBuildInputs = [
+    pkg-config
+    makeWrapper
+  ];
+
+  postInstall = ''
+    install -Dm644 modes/default.toml $out/share/octotype/modes/default.toml
+    install -Dm644 modes/perfectionism.toml $out/share/octotype/modes/perfectionism.toml
+    install -Dm644 modes/wordcount.toml $out/share/octotype/modes/wordcount.toml
+
+    mkdir -p $out/share/octotype/sources
+    substitute sources/random.toml $out/share/octotype/sources/random.toml \
+      --replace-fail './gibberish.sh' './random.sh'
+    install -Dm755 sources/random.sh $out/share/octotype/sources/random.sh
+
+    wrapProgram $out/bin/octotype \
+      --run 'CONFIG_DIR=''${XDG_CONFIG_HOME:-$HOME/.config}/octotype; mkdir -p "$CONFIG_DIR"/{modes,sources}; [ ! -f "$CONFIG_DIR/modes/default.toml" ] && cp '"$out"'/share/octotype/modes/*.toml "$CONFIG_DIR/modes/" 2>/dev/null || true; [ ! -f "$CONFIG_DIR/sources/random.toml" ] && cp '"$out"'/share/octotype/sources/* "$CONFIG_DIR/sources/" 2>/dev/null || true'
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/mahlquistj/octotype/releases/tag/v${finalAttrs.version}";
+    description = "TUI typing trainer inspired by monkeytype with a focus on customization";
+    homepage = "https://github.com/mahlquistj/octotype";
+    license = lib.licenses.mit;
+    mainProgram = "octotype";
+    maintainers = with lib.maintainers; [ linuxmobile ];
+    platforms = lib.platforms.linux;
+  };
+})
