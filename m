From: "Anh Nguyen" <anhdhnguyen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tomodorange: init at 0.1.2
Date: Wed, 13 May 2026 10:24:45 +0000
Message-ID: <519743.patch.f1a7ff8af859@nixpkgs.nixlore.dev>
In-Reply-To: <519743@nixpkgs.nixlore.dev>
References: <519743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519743/commits/f1a7ff8af859991dc0a6257702ffa260de032aaf
X-GitHub-Login: 1dragon-xyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tomodorange/package.nix | 58 +++++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/to/tomodorange/package.nix

diff --git a/pkgs/by-name/to/tomodorange/package.nix b/pkgs/by-name/to/tomodorange/package.nix
new file mode 100644
index 000000000000..29dc8ed4d9e4
--- /dev/null
+++ b/pkgs/by-name/to/tomodorange/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  libcosmicAppHook,
+  alsa-lib,
+  dbus,
+  expat,
+  fontconfig,
+  freetype,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "tomodorange";
+  version = "0.1.2";
+
+  src = fetchFromGitHub {
+    owner = "1dragon-xyz";
+    repo = "tomodorange";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-o90ltaF5J4dX918R6cX+cvCNXht32AVVwvVWUBt38jo=";
+  };
+
+  cargoHash = "sha256-1sBjtQmD9eWzGBXKea6Wa1pccwtmKTy9WcygG1NdLBY=";
+
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    libcosmicAppHook
+  ];
+
+  buildInputs = [
+    alsa-lib
+    dbus
+    expat
+    fontconfig
+    freetype
+  ];
+
+  postInstall = ''
+    install -Dm644 io.github._1dragon_xyz.tomodorange.desktop -t $out/share/applications
+    install -Dm644 assets/icon.png $out/share/icons/hicolor/256x256/apps/io.github._1dragon_xyz.tomodorange.png
+    install -Dm644 io.github._1dragon_xyz.tomodorange.metainfo.xml -t $out/share/metainfo
+  '';
+
+  meta = {
+    description = "Native COSMIC™ Pomodoro timer for deep focus";
+    homepage = "https://github.com/1dragon-xyz/tomodorange";
+    changelog = "https://github.com/1dragon-xyz/tomodorange/releases/tag/v${finalAttrs.version}";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = [ ];
+    platforms = lib.platforms.linux;
+    mainProgram = "tomodorange";
+  };
+})
