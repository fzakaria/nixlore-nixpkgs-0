From: "knikou01" <166297224+knikou01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hyprkbm: init at 0.1.0
Date: Wed, 28 Oct 2026 17:08:36 +0000
Message-ID: <580136.patch.a08d63368001@nixpkgs.nixlore.dev>
In-Reply-To: <580136@nixpkgs.nixlore.dev>
References: <580136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580136/commits/a08d63368001e933235bc55c5b0a1ad3e6e1fe44
X-GitHub-Login: knikou01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/hy/hyprkbm/package.nix | 60 +++++++++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/hy/hyprkbm/package.nix

diff --git a/pkgs/by-name/hy/hyprkbm/package.nix b/pkgs/by-name/hy/hyprkbm/package.nix
new file mode 100644
index 000000000000..f50b13865440
--- /dev/null
+++ b/pkgs/by-name/hy/hyprkbm/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  makeWrapper,
+  python3,
+  lua5_4,
+  libnotify,
+  quickshell,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "hyprkbm";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "phos-org";
+    repo = "hyprKBM";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-fI+uuxV7LoujejIhMRWAYgSYcU6839pRV99IsrW/qf0=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ python3 ];
+
+  dontBuild = true;
+
+  makeFlags = [ "PREFIX=${placeholder "out"}" ];
+
+  # hyprctl comes from the running Hyprland; Lua reads hyprland.lua, Quickshell
+  # draws the panel and the cheatsheet, notify-send reports a failed apply.
+  postFixup = ''
+    for tool in hyprkbm hyprkbm-apply hyprkbm-watch; do
+      wrapProgram $out/lib/hyprkbm/bin/$tool \
+        --prefix PATH : ${
+          lib.makeBinPath [
+            lua5_4
+            quickshell
+            libnotify
+          ]
+        }
+    done
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Keyboard-first keybind manager for Hyprland's Lua config";
+    homepage = "https://github.com/phos-org/hyprKBM";
+    changelog = "https://github.com/phos-org/hyprKBM/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    mainProgram = "hyprkbm";
+    maintainers = with lib.maintainers; [ kakaouskias ];
+  };
+})
