From: "fexiven@picomail.one" <48439988+Fexiven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] x1ctl: init at 0.3.0
Date: Wed, 14 Oct 2026 11:00:28 +0000
Message-ID: <573971.patch.ad0713ac1d8e@nixpkgs.nixlore.dev>
In-Reply-To: <573971@nixpkgs.nixlore.dev>
References: <573971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573971/commits/ad0713ac1d8e6633baaf199155a94c059cb6e1df
X-GitHub-Login: Fexiven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/x1/x1ctl/package.nix | 68 +++++++++++++++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/x1/x1ctl/package.nix

diff --git a/pkgs/by-name/x1/x1ctl/package.nix b/pkgs/by-name/x1/x1ctl/package.nix
new file mode 100644
index 000000000000..4ebe1fcd5679
--- /dev/null
+++ b/pkgs/by-name/x1/x1ctl/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  makeWrapper,
+  libGL,
+  vulkan-loader,
+  wayland,
+  libxkbcommon,
+  libx11,
+  libxcursor,
+  libxrandr,
+  libxi,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "x1ctl";
+  version = "0.3.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Fexiven";
+    repo = "x1ctl";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-MtwbJfJm0jjPn2Tm7U7AT4NzEbbjfnvISVB1yGRbejA=";
+  };
+
+  cargoHash = "sha256-yYAeJRAfbc0dHvgqrRlQBcxN6OV7xs3oOzxZQIMhsek=";
+
+  buildFeatures = [ "gui" ];
+  nativeBuildInputs = [ makeWrapper ];
+
+  postInstall = ''
+    install -Dm644 packaging/70-sound-blaster-x1.rules -t $out/lib/udev/rules.d
+    install -Dm644 packaging/x1d.service packaging/x1-tray.service -t $out/lib/systemd/user
+    install -Dm644 packaging/io.github.x1ctl.service -t $out/share/dbus-1/services
+    install -Dm644 packaging/io.github.x1ctl.X1Gui.desktop -t $out/share/applications
+    install -Dm644 packaging/io.github.x1ctl.X1Gui.svg -t $out/share/icons/hicolor/scalable/apps
+    substituteInPlace $out/lib/systemd/user/*.service $out/share/dbus-1/services/*.service \
+      --replace-fail /usr/bin/ $out/bin/
+  '';
+
+  # egui loads GL/Vulkan, Wayland and X11 with dlopen
+  postFixup = ''
+    wrapProgram $out/bin/x1-gui --prefix LD_LIBRARY_PATH : ${
+      lib.makeLibraryPath [
+        libGL
+        vulkan-loader
+        wayland
+        libxkbcommon
+        libx11
+        libxcursor
+        libxrandr
+        libxi
+      ]
+    }
+  '';
+
+  meta = {
+    description = "Control daemon, CLI and GUI for the Creative Sound Blaster X1";
+    homepage = "https://github.com/Fexiven/x1ctl";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fexiven ];
+    mainProgram = "x1ctl";
+    platforms = lib.platforms.linux;
+  };
+})
