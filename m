From: "Nguyen Hong Hiep" <syaorancode@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fcitx5-areca: init at 4.0.3
Date: Fri, 21 Aug 2026 11:42:09 +0000
Message-ID: <555032.patch.4ef570dfb381@nixpkgs.nixlore.dev>
In-Reply-To: <555032@nixpkgs.nixlore.dev>
References: <555032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555032/commits/4ef570dfb381134b23ef483ded840add54d6fbac
X-GitHub-Login: justanoobcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcitx5-areca/package.nix | 60 ++++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/fc/fcitx5-areca/package.nix

diff --git a/pkgs/by-name/fc/fcitx5-areca/package.nix b/pkgs/by-name/fc/fcitx5-areca/package.nix
new file mode 100644
index 000000000000..7d1b4113157d
--- /dev/null
+++ b/pkgs/by-name/fc/fcitx5-areca/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenv,
+  cmake,
+  fcitx5,
+  fetchFromGitHub,
+  go,
+  pkg-config,
+  ninja,
+  nix-update-script,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fcitx5-areca";
+  version = "4.0.3";
+
+  src = fetchFromGitHub {
+    owner = "xhkzeroone";
+    repo = "ArecaIME";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-tjNKRU3yTIOGxkpE2RSuTa7lLZtQvFcUQ0ELCQyinVc=";
+    fetchSubmodules = true;
+  };
+
+  strictDeps = true;
+
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    cmake
+    go
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    fcitx5
+  ];
+
+  preConfigure = ''
+    export GOCACHE=$TMPDIR/go-cache
+    export GOPATH=$TMPDIR/go
+    export GOPROXY=off
+  '';
+
+  cmakeFlags = [
+    "-DCMAKE_BUILD_TYPE=Release"
+  ];
+
+  doCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A Vietnamese input method addon for Fcitx5";
+    homepage = "https://github.com/xhkzeroone/ArecaIME";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ justanoobcoder ];
+    platforms = lib.platforms.linux;
+  };
+})
