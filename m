From: "OpalAayan" <mineraayan04569@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] snappy-switcher: init at 2.0
Date: Tue, 03 Feb 2026 21:44:32 +0000
Message-ID: <486697.patch.91e7d76a9dbb@nixpkgs.nixlore.dev>
In-Reply-To: <486697@nixpkgs.nixlore.dev>
References: <486697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486697/commits/91e7d76a9dbb91b20dcde491e760d906a9781aa1
X-GitHub-Login: OpalAayan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snappy-switcher/package.nix | 83 +++++++++++++++++++++
 1 file changed, 83 insertions(+)
 create mode 100644 pkgs/by-name/sn/snappy-switcher/package.nix

diff --git a/pkgs/by-name/sn/snappy-switcher/package.nix b/pkgs/by-name/sn/snappy-switcher/package.nix
new file mode 100644
index 000000000000..d2301a51d7c3
--- /dev/null
+++ b/pkgs/by-name/sn/snappy-switcher/package.nix
@@ -0,0 +1,83 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  wayland-scanner,
+  makeWrapper,
+  wayland,
+  wayland-protocols,
+  cairo,
+  pango,
+  json_c,
+  libxkbcommon,
+  glib,
+  librsvg,
+  gdk-pixbuf,
+  coreutils,
+  gnugrep,
+  gnused,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "snappy-switcher";
+  version = "2.0";
+
+  src = fetchFromGitHub {
+    owner = "OpalAayan";
+    repo = "snappy-switcher";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-yc9oQcEqbnx9GJhNiuvNT9ueUxFAYzQu4WKB9F+ywkE=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    wayland-scanner
+    makeWrapper
+  ];
+
+  buildInputs = [
+    wayland
+    wayland-protocols
+    cairo
+    pango
+    json_c
+    libxkbcommon
+    glib
+    librsvg
+    gdk-pixbuf
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    mkdir -p $out/share/snappy-switcher/themes
+    mkdir -p $out/share/doc/snappy-switcher
+
+    install -m 755 snappy-switcher $out/bin/
+    install -m 644 themes/*.ini $out/share/snappy-switcher/themes/
+    install -m 644 config.ini.example $out/share/doc/snappy-switcher/
+    install -m 644 README.md $out/share/doc/snappy-switcher/
+
+    # Install and wrap scripts
+    install -m 755 scripts/snappy-wrapper.sh $out/bin/snappy-wrapper
+    wrapProgram $out/bin/snappy-wrapper \
+      --prefix PATH : ${lib.makeBinPath [ coreutils gnugrep gnused ]}
+
+    install -m 755 scripts/install-config.sh $out/bin/snappy-install-config
+    wrapProgram $out/bin/snappy-install-config \
+      --prefix PATH : ${lib.makeBinPath [ coreutils gnugrep gnused ]}
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Fast, animated Alt+Tab window switcher for Hyprland";
+    homepage = "https://github.com/OpalAayan/snappy-switcher";
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [OpalAayan];
+    mainProgram = "snappy-switcher";
+  };
+})
