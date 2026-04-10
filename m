From: "Zerodya" <npagliuca2001@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wl-freeze: rename from hyprfreeze; 1.2.0 -> 2.0.2
Date: Fri, 10 Apr 2026 17:46:31 +0000
Message-ID: <508697.patch.35338c5cbbe1@nixpkgs.nixlore.dev>
In-Reply-To: <508697@nixpkgs.nixlore.dev>
References: <508697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508697/commits/35338c5cbbe147de2688e4a45512e7d506d5c13a
X-GitHub-Login: Zerodya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprfreeze/package.nix | 58 ----------------------
 pkgs/by-name/wl/wl-freeze/package.nix  | 66 ++++++++++++++++++++++++++
 pkgs/top-level/aliases.nix             |  1 +
 3 files changed, 67 insertions(+), 58 deletions(-)
 delete mode 100644 pkgs/by-name/hy/hyprfreeze/package.nix
 create mode 100644 pkgs/by-name/wl/wl-freeze/package.nix

diff --git a/pkgs/by-name/hy/hyprfreeze/package.nix b/pkgs/by-name/hy/hyprfreeze/package.nix
deleted file mode 100644
index 004bfe792e41..000000000000
--- a/pkgs/by-name/hy/hyprfreeze/package.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  makeWrapper,
-  jq,
-  procps,
-  psmisc,
-  libnotify,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "hyprfreeze";
-  version = "1.2.0";
-
-  src = fetchFromGitHub {
-    owner = "Zerodya";
-    repo = "hyprfreeze";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-omwAWBEnb14ZBux7bvXSJyi7FI1LZ5GaZFn46/bWJA4=";
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm755 hyprfreeze $out/bin/hyprfreeze
-
-    # Install shell completions
-    install -Dm444 completions/bash/hyprfreeze $out/share/bash-completion/completions/hyprfreeze
-    install -Dm444 completions/zsh/_hyprfreeze $out/share/zsh/site-functions/_hyprfreeze
-    install -Dm444 completions/fish/hyprfreeze.fish $out/share/fish/completions/hyprfreeze.fish
-
-    runHook postInstall
-  '';
-
-  postFixup = ''
-    wrapProgram $out/bin/hyprfreeze \
-      --prefix PATH : ${
-        lib.makeBinPath [
-          jq
-          procps
-          psmisc
-          libnotify
-        ]
-      }
-  '';
-
-  meta = {
-    description = "Utility to suspend a game process (and other programs) in Hyprland";
-    homepage = "https://github.com/Zerodya/hyprfreeze";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ zerodya ];
-    platforms = lib.platforms.linux;
-    mainProgram = "hyprfreeze";
-  };
-})
diff --git a/pkgs/by-name/wl/wl-freeze/package.nix b/pkgs/by-name/wl/wl-freeze/package.nix
new file mode 100644
index 000000000000..720a207bdc6a
--- /dev/null
+++ b/pkgs/by-name/wl/wl-freeze/package.nix
@@ -0,0 +1,66 @@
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
+stdenv.mkDerivation (finalAttrs: {
+  pname = "wl-freeze";
+  version = "2.0.2";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Zerodya";
+    repo = "wl-freeze";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-miyDiUN86Zy9RfVm1MefKrYihX4+bFv6Jr4Cl4GzGz8=";
+  };
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 wl-freeze $out/bin/wl-freeze
+
+    # Install shell completions
+    installShellCompletion \
+      --cmd wl-freeze \
+      --bash completions/bash/wl-freeze \
+      --zsh completions/zsh/_wl-freeze \
+      --fish completions/fish/wl-freeze.fish
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/wl-freeze \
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
+    description = "Utility to suspend a game process (and other programs) in Wayland compositors";
+    homepage = "https://github.com/Zerodya/wl-freeze";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ zerodya ];
+    platforms = lib.platforms.linux;
+    mainProgram = "wl-freeze";
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 3bc5e011e89a..90150e71efc4 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -922,6 +922,7 @@ mapAliases {
   http-prompt = throw "'http-prompt' has been removed as it was broken and unmaintained upstream"; # Added 2025-11-26
   hydra_unstable = throw "'hydra_unstable' has been renamed to/replaced by 'hydra'"; # Converted to throw 2025-10-27
   hydraAntLogger = warnAlias "'hydraAntLogger' has been renamed to 'hydra-ant-logger'" hydra-ant-logger; # Added 2026-02-08
+  hyprfreeze = warnAlias "'hyprfreeze' has been renamed to 'wl-freeze'" wl-freeze; # Added 2026-04-10
   i3-gaps = throw "'i3-gaps' has been renamed to/replaced by 'i3'"; # Converted to throw 2025-10-27
   i3lock-pixeled = throw "'i3lock-pixeled' has been unmaintained for several years now."; # Converted to throw 2026-01-24
   ibm-sw-tpm2 = throw "ibm-sw-tpm2 has been removed, as it was broken"; # Added 2025-08-25
