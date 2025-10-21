From: "Zerodya" <npagliuca2001@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hyprfreeze: init at 1.2.0
Date: Tue, 21 Oct 2025 22:08:55 +0000
Message-ID: <454367.patch.86a92e49c4aa@nixpkgs.nixlore.dev>
In-Reply-To: <454367@nixpkgs.nixlore.dev>
References: <454367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454367/commits/86a92e49c4aa81f737d18bae97953d9744af910e
X-GitHub-Login: Zerodya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprfreeze/package.nix | 58 ++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/hy/hyprfreeze/package.nix

diff --git a/pkgs/by-name/hy/hyprfreeze/package.nix b/pkgs/by-name/hy/hyprfreeze/package.nix
new file mode 100644
index 000000000000..4a5b6638098a
--- /dev/null
+++ b/pkgs/by-name/hy/hyprfreeze/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  makeWrapper,
+  jq,
+  procps,
+  psmisc,
+  libnotify,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "hyprfreeze";
+  version = "1.2.0";
+
+  src = fetchFromGitHub {
+    owner = "Zerodya";
+    repo = "hyprfreeze";
+    tag = "v${version}";
+    hash = "sha256-omwAWBEnb14ZBux7bvXSJyi7FI1LZ5GaZFn46/bWJA4=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 hyprfreeze $out/bin/hyprfreeze
+
+    # Install shell completions
+    install -Dm444 completions/bash/hyprfreeze $out/share/bash-completion/completions/hyprfreeze
+    install -Dm444 completions/zsh/_hyprfreeze $out/share/zsh/site-functions/_hyprfreeze
+    install -Dm444 completions/fish/hyprfreeze.fish $out/share/fish/completions/hyprfreeze.fish
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/hyprfreeze \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          jq
+          procps
+          psmisc
+          libnotify
+        ]
+      }
+  '';
+
+  meta = {
+    description = "Utility to suspend a game process (and other programs) in Hyprland";
+    homepage = "https://github.com/Zerodya/hyprfreeze";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ zerodya ];
+    platforms = lib.platforms.linux;
+    mainProgram = "hyprfreeze";
+  };
+}
