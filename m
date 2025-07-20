From: =?utf-8?b?UMOpdGVyIEJvaG5lciAoeHp2Zik=?= <peter@bohner.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] icecream-sundae: init at v1.1.0
Date: Sun, 20 Jul 2025 14:50:36 +0000
Message-ID: <426953.patch.d96642705c7e@nixpkgs.nixlore.dev>
In-Reply-To: <426953@nixpkgs.nixlore.dev>
References: <426953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426953/commits/d96642705c7e2d09067f36e1039b5608f3b1bd2d
X-GitHub-Login: x-zvf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit packages
[icecream-sundae](https://github.com/JPEWdev/icecream-sundae/tree/master),
a TUI monitoring program for icecream/icc compile clusters.
---
 pkgs/by-name/ic/icecream-sundae/package.nix | 57 +++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/ic/icecream-sundae/package.nix

diff --git a/pkgs/by-name/ic/icecream-sundae/package.nix b/pkgs/by-name/ic/icecream-sundae/package.nix
new file mode 100644
index 000000000000..30da2fdbb2f1
--- /dev/null
+++ b/pkgs/by-name/ic/icecream-sundae/package.nix
@@ -0,0 +1,57 @@
+{
+  fetchFromGitHub,
+  glib,
+  icecream,
+  lib,
+  libcap_ng,
+  libnl,
+  lzo,
+  meson,
+  ncurses,
+  ninja,
+  nix-update-script,
+  pkg-config,
+  stdenv,
+  zstd,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "icecream-sundae";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "JPEWdev";
+    repo = "icecream-sundae";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-XFDVkPRwjbJa79lLMeMN78uuHGQRJ8rH10dKipCDjM8=";
+  };
+
+  passthru.updateScript = nix-update-script { };
+
+  buildInputs = [
+    ncurses
+    glib
+    libnl
+    icecream
+    lzo
+    libcap_ng
+    zstd
+  ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  meta = {
+    description = "TUI for monitoring icecream clusters";
+    homepage = "https://github.com/JPEWdev/icecream-sundae/";
+    changelog = "https://github.com/JPEWdev/icecream-sundae/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "icecream-sundae";
+    maintainers = with lib.maintainers; [
+      x-zvf
+    ];
+  };
+})
