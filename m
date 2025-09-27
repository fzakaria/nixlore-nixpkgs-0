From: "thattemperature" <2719023332@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] future-cursor-theme: init at 0-unstable-2021-07-16
Date: Sat, 27 Sep 2025 13:50:50 +0000
Message-ID: <446647.patch.b7c3f0628c92@nixpkgs.nixlore.dev>
In-Reply-To: <446647@nixpkgs.nixlore.dev>
References: <446647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446647/commits/b7c3f0628c921b4589f2afc0711c2bfaf6132976
X-GitHub-Login: thattemperature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fu/future-cursor-theme/package.nix        | 38 +++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/fu/future-cursor-theme/package.nix

diff --git a/pkgs/by-name/fu/future-cursor-theme/package.nix b/pkgs/by-name/fu/future-cursor-theme/package.nix
new file mode 100644
index 000000000000..d99934b3172c
--- /dev/null
+++ b/pkgs/by-name/fu/future-cursor-theme/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+
+stdenvNoCC.mkDerivation {
+
+  pname = "future-cursor-theme";
+  version = "0-unstable-2021-07-16";
+
+  src = fetchFromGitHub {
+    owner = "yeyushengfan258";
+    repo = "Future-cursors";
+    rev = "587c14d2f5bd2dc34095a4efbb1a729eb72a1d36";
+    hash = "sha256-ziEgMasNVhfzqeURjYJK1l5BeIHk8GK6C4ONHQR7FyY=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    DEST_DIR=$out/share/icons/Future-cursors
+    mkdir -p $DEST_DIR
+    cp -r dist/* $DEST_DIR
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Cursor theme inspired by macOS and based on capitaine-cursors";
+    homepage = "https://github.com/yeyushengfan258/Future-cursors";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [
+      thattemperature
+    ];
+  };
+
+}
