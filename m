From: "tylerstyle" <tylerstyle.de@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dfdisk: init at 0.1.2
Date: Thu, 03 Sep 2026 16:46:56 +0000
Message-ID: <559587.patch.878d35faeef1@nixpkgs.nixlore.dev>
In-Reply-To: <559587@nixpkgs.nixlore.dev>
References: <559587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559587/commits/878d35faeef153b2b36a94fd0cb05f1968913681
X-GitHub-Login: tylerstyle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/df/dfdisk/package.nix | 64 ++++++++++++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/df/dfdisk/package.nix

diff --git a/pkgs/by-name/df/dfdisk/package.nix b/pkgs/by-name/df/dfdisk/package.nix
new file mode 100644
index 000000000000..115e698f7818
--- /dev/null
+++ b/pkgs/by-name/df/dfdisk/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  makeWrapper,
+  pkg-config,
+  libewf,
+  smartmontools,
+  ddrescue,
+  util-linux,
+  systemd,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "dfdisk";
+  version = "0.1.2";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "tylerstyle";
+    repo = "dfdisk";
+    rev = "v${version}";
+    hash = "sha256-dvcRwTGB0UsHlv7pUc3GXeYoUXrE49HtRUWs4tJyKX0=";
+  };
+
+  cargoHash = "sha256-sfJxgqm9MHZOC/xpE/8GcMBGKKFQRiWgYWZkN466OyI=";
+
+  nativeBuildInputs = [
+    pkg-config
+    makeWrapper
+  ];
+
+  buildInputs = [
+    libewf
+    smartmontools
+    ddrescue
+    util-linux
+    systemd
+  ];
+
+  postInstall = ''
+    wrapProgram $out/bin/dfdisk \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          libewf
+          smartmontools
+          ddrescue
+          util-linux
+          systemd
+        ]
+      }
+  '';
+
+  meta = with lib; {
+    description = "Modern forensic disk imaging, damaged media rescue and conversion CLI/TUI tool";
+    homepage = "https://github.com/tylerstyle/dfdisk";
+    changelog = "https://github.com/tylerstyle/dfdisk/releases/tag/v${version}";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ tylerstyle ];
+    mainProgram = "dfdisk";
+    platforms = platforms.linux;
+  };
+}
