From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ffda-network-setup-mode-send-request: init at 1.0.0
Date: Mon, 13 Oct 2025 19:30:06 +0000
Message-ID: <451763.patch.b4728d39ea00@nixpkgs.nixlore.dev>
In-Reply-To: <451763@nixpkgs.nixlore.dev>
References: <451763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451763/commits/b4728d39ea007c4848960d3adb3068cfcd29e6bd
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package.nix                               | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/ff/ffda-network-setup-mode-send-request/package.nix

diff --git a/pkgs/by-name/ff/ffda-network-setup-mode-send-request/package.nix b/pkgs/by-name/ff/ffda-network-setup-mode-send-request/package.nix
new file mode 100644
index 000000000000..728642565de9
--- /dev/null
+++ b/pkgs/by-name/ff/ffda-network-setup-mode-send-request/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  fetchgit,
+}:
+
+stdenv.mkDerivation {
+  pname = "ffda-network-setup-mode-send-request";
+  version = "1.0.0";
+
+  src = fetchgit {
+    url = "https://github.com/freifunk-gluon/community-packages.git";
+    rev = "1493e17ff7574dd0fd0bbab7b4d4e3a6ac83656f";
+    sha256 = "sha256-/2WvdQULS8d+PVJuHvod7AL2VF8RQ4hgzIGBu+KR5ME=";
+    sparseCheckout = [
+      "ffda-network-setup-mode/src"
+    ];
+    deepClone = false;
+  };
+
+  buildPhase = ''
+    cd ffda-network-setup-mode/src
+    make send-network-request
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp send-network-request $out/bin/ffda-network-setup-mode-send-request
+  '';
+
+  meta = {
+    description = "Activate freifunk-gluon setup-mode using a magic packet.";
+    homepage = "https://github.com/freifunk-gluon/community-packages/tree/main/ffda-network-setup-mode";
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ herbetom ];
+    mainProgram = "ffda-network-setup-mode-send-request";
+  };
+}
