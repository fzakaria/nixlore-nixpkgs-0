From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libssc: init at 0.2.2
Date: Sun, 16 Nov 2025 13:24:48 +0000
Message-ID: <462230.patch.922f67f42c26@nixpkgs.nixlore.dev>
In-Reply-To: <462230@nixpkgs.nixlore.dev>
References: <462230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462230/commits/922f67f42c2616d7a7854935473ded99c77ad113
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libssc/package.nix | 51 ++++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/li/libssc/package.nix

diff --git a/pkgs/by-name/li/libssc/package.nix b/pkgs/by-name/li/libssc/package.nix
new file mode 100644
index 000000000000..728c0b8c2abc
--- /dev/null
+++ b/pkgs/by-name/li/libssc/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitea,
+  meson,
+  ninja,
+  glib,
+  pkg-config,
+  libqmi,
+  protobufc,
+  protobuf,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libssc";
+  version = "0.2.2";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "DylanVanAssche";
+    repo = "libssc";
+    tag = "v${version}";
+    hash = "sha256-vc3phLAURKXAVD/o4uiGkBtJ3wsbLEfkwygMltEhqug=";
+    fetchSubmodules = false;
+  };
+
+  buildInputs = [
+    glib
+    protobufc
+  ];
+
+  propagatedBuildInputs = [
+    libqmi
+  ];
+
+  nativeBuildInputs = [
+    protobuf
+    pkg-config
+    meson
+    ninja
+  ];
+
+  meta = {
+    description = "Library for exposing Qualcomm Sensor Core sensors to Linux";
+    homepage = "https://codeberg.org/DylanVanAssche/libssc";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ matthewcroughan ];
+    mainProgram = "libssc";
+    platforms = lib.platforms.all;
+  };
+}
