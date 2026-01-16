From: "Metehan Yurtseven" <metehan.yurtseven@itsolutions-gg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] hyprvoice: init at version 1.0.0
Date: Fri, 16 Jan 2026 22:51:16 +0000
Message-ID: <480836.patch.7400ec78e8b4@nixpkgs.nixlore.dev>
In-Reply-To: <480836@nixpkgs.nixlore.dev>
References: <480836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480836/commits/7400ec78e8b45930d88a07e14766824dc94fec16
X-GitHub-Login: MetehanYurtseven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprvoice/package.nix | 75 +++++++++++++++++++++++++++
 1 file changed, 75 insertions(+)
 create mode 100644 pkgs/by-name/hy/hyprvoice/package.nix

diff --git a/pkgs/by-name/hy/hyprvoice/package.nix b/pkgs/by-name/hy/hyprvoice/package.nix
new file mode 100644
index 000000000000..9e230da841b8
--- /dev/null
+++ b/pkgs/by-name/hy/hyprvoice/package.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  makeWrapper,
+  whisper-cpp,
+  pipewire,
+  wl-clipboard,
+  wtype,
+  ydotool,
+  libnotify,
+  withWhisper ? true,
+}:
+buildGoModule (finalAttrs: {
+  pname = "hyprvoice";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "LeonardoTrapani";
+    repo = "hyprvoice";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-geIjm5vChQwO44eSw8E9Tp8d4QkL3IGIdI7Xvpz9Eu8=";
+  };
+
+  vendorHash = "sha256-b1IsFlhj+xTQT/4PzL97YjVjjS7TQtcIsbeK3dLOxR4=";
+
+  env.CI = "true";
+
+  nativeCheckInputs = [
+    wl-clipboard
+    wtype
+    ydotool
+  ];
+
+  nativeBuildInputs = [
+    installShellFiles
+    makeWrapper
+  ];
+
+  postInstall = ''
+    installShellCompletion --cmd hyprvoice \
+      --bash <($out/bin/hyprvoice completion bash) \
+      --zsh <($out/bin/hyprvoice completion zsh) \
+      --fish <($out/bin/hyprvoice completion fish)
+
+    wrapProgram $out/bin/hyprvoice \
+      --prefix PATH : ${
+        lib.makeBinPath (
+          [
+            pipewire
+            wl-clipboard
+            wtype
+            ydotool
+            libnotify
+          ]
+          ++ lib.optionals withWhisper [ whisper-cpp ]
+        )
+      }
+  '';
+
+  meta = {
+    description = "Voice-powered typing for Hyprland/Wayland";
+    longDescription = ''
+      Press a toggle key, speak, and get instant text input.
+      Built natively for Wayland/Hyprland - no X11 hacks or workarounds,
+      just clean integration with modern Linux desktops.
+    '';
+    homepage = "https://github.com/LeonardoTrapani/hyprvoice";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    mainProgram = "hyprvoice";
+    maintainers = with lib.maintainers; [ metehanyurtseven ];
+  };
+})
