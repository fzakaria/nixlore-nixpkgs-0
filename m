From: "Artemis Tosini" <artemis.tosini@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libudev-devd: init at 0.6.0
Date: Thu, 12 Feb 2026 18:17:23 +0000
Message-ID: <489869.patch.dd9097bbd914@nixpkgs.nixlore.dev>
In-Reply-To: <489869@nixpkgs.nixlore.dev>
References: <489869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489869/commits/dd9097bbd91423f81b904adb6a6e790c1f76283f
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libudev-devd/package.nix | 48 ++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/li/libudev-devd/package.nix

diff --git a/pkgs/by-name/li/libudev-devd/package.nix b/pkgs/by-name/li/libudev-devd/package.nix
new file mode 100644
index 000000000000..a0a5d232b1c8
--- /dev/null
+++ b/pkgs/by-name/li/libudev-devd/package.nix
@@ -0,0 +1,48 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  evdev-proto,
+  freebsd,
+}:
+
+stdenv.mkDerivation rec {
+  name = "libudev-devd";
+  version = "0.6.0";
+
+  src = fetchFromGitHub {
+    owner = "wulf7";
+    repo = "libudev-devd";
+    rev = "v${version}";
+    hash = "sha256-CrRPJMJRYiYyEIy5XPFk286S87/paf6OfGkEdRPv28I=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    freebsd.libdevinfo
+    evdev-proto
+  ];
+
+  mesonFlags = [
+    "-Denable-gpl=true"
+  ];
+
+  meta = {
+    description = "libudev-compatible interface for devd";
+    homepage = "https://github.com/wulf7/libudev-devd";
+    license = with lib.licenses; [
+      bsd2
+      gpl2
+    ];
+    maintainers = with lib.maintainers; [ artemist ];
+    platforms = lib.platforms.freebsd;
+  };
+}
