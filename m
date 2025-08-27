From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matebook-applet: init at 3.1.0
Date: Wed, 27 Aug 2025 21:57:33 +0000
Message-ID: <437685.patch.36010df39c14@nixpkgs.nixlore.dev>
In-Reply-To: <437685@nixpkgs.nixlore.dev>
References: <437685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437685/commits/36010df39c1452ce249d1dd1d970d792a9e8b492
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/matebook-applet/package.nix | 52 +++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/ma/matebook-applet/package.nix

diff --git a/pkgs/by-name/ma/matebook-applet/package.nix b/pkgs/by-name/ma/matebook-applet/package.nix
new file mode 100644
index 000000000000..4230ae5d3d88
--- /dev/null
+++ b/pkgs/by-name/ma/matebook-applet/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  pkg-config,
+  libayatana-appindicator,
+  gtk3,
+}:
+
+buildGoModule rec {
+  pname = "matebook-applet";
+  version = "3.1.0";
+
+  src = fetchFromGitHub {
+    owner = "nekr0z";
+    repo = "matebook-applet";
+    tag = "v${version}";
+    hash = "sha256-/ysxtYljp2B4CtVJxijsu6dykS0Gz3t02FFcB4E4jH4=";
+  };
+
+  vendorHash = "sha256-lnkU0FiEothUQyj5JQZLoh6IcovKeB9UACHx73siMcY=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    libayatana-appindicator
+    gtk3
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  postInstall = ''
+    install -Dm644 matebook-applet.desktop -t "$out/share/applications/"
+    install -Dm644 assets/matebook-applet.png -t "$out/share/icons/hicolor/512x512/apps/"
+    install -Dm644 matebook-applet.1 -t "$out/share/man/man1/"
+  '';
+
+  meta = {
+    description = "System tray applet/control app for Huawei Matebook";
+    homepage = "https://github.com/nekr0z/matebook-applet";
+    changelog = "https://github.com/nekr0z/matebook-applet/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.gpl3Only;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [ sandarukasa ];
+    mainProgram = "matebook-applet";
+  };
+}
