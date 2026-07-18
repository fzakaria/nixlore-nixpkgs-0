From: "yvnth" <yvnth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] msnap: init at 0.6.1
Date: Sat, 18 Jul 2026 15:10:36 +0000
Message-ID: <543252.patch.2dd825f6652d@nixpkgs.nixlore.dev>
In-Reply-To: <543252@nixpkgs.nixlore.dev>
References: <543252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543252/commits/2dd825f6652d8d5daf4522178cf7f7a54fa61e60
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

msnap: address review feedback, add versionCheckHook

msnap: address review feedback (bashNonInteractive, postInstall split)

msnap: switch to makeWrapper

msnap: switch to makeWrapper, update to 0.6.1

msnap: use bashInteractive + patchShebangs instead of manual substituteInPlace

msnap: use bashInteractive + patchShebangs instead of manual substituteInPlace

trigger CI rerun

trigger CI rerun
---
 pkgs/by-name/ms/msnap/package.nix | 75 +++++++++++++++++++++++++++++++
 1 file changed, 75 insertions(+)
 create mode 100644 pkgs/by-name/ms/msnap/package.nix

diff --git a/pkgs/by-name/ms/msnap/package.nix b/pkgs/by-name/ms/msnap/package.nix
new file mode 100644
index 000000000000..dfd26de31786
--- /dev/null
+++ b/pkgs/by-name/ms/msnap/package.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  makeWrapper,
+  versionCheckHook,
+  nix-update-script,
+  bashNonInteractive,
+  grim,
+  slurp,
+  wl-clipboard,
+  libnotify,
+  wayfreeze,
+  satty,
+  gpu-screen-recorder,
+  ffmpeg,
+  quickshell,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  pname = "msnap";
+  version = "0.6.1";
+
+  src = fetchFromGitHub {
+    owner = "xtheeq";
+    repo = "msnap";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Iy15f5dPO3WC/W1avDNYQdFERSXHxwH7ZrpUcIFeLhw=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ bashNonInteractive ];
+
+  dontConfigure = true;
+
+  makeFlags = [
+    "PREFIX=$(out)"
+    "SYSCONFDIR=$(out)/etc/xdg"
+    "LOCALSTATEDIR=$(out)/var/lib"
+  ];
+
+  postInstall = ''
+    wrapProgram "$out/bin/msnap" \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          grim
+          slurp
+          wl-clipboard
+          libnotify
+          wayfreeze
+          satty
+          gpu-screen-recorder
+          ffmpeg
+          quickshell
+        ]
+      }
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Screenshot and screencast utility for mango";
+    homepage = "https://github.com/xtheeq/msnap";
+    changelog = "https://github.com/xtheeq/msnap/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yvnth ];
+    platforms = lib.platforms.linux;
+    mainProgram = "msnap";
+  };
+})
