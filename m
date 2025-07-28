From: "Alejandro Soto" <alejandro@34project.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kbuild-standalone: init at 6.9
Date: Mon, 28 Jul 2025 20:20:27 +0000
Message-ID: <429183.patch.3ee5d4c974aa@nixpkgs.nixlore.dev>
In-Reply-To: <429183@nixpkgs.nixlore.dev>
References: <429183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429183/commits/3ee5d4c974aaeefa5fe47b0e7c5b5684168813ae
X-GitHub-Login: 3442
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kb/kbuild-standalone/package.nix | 55 +++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/kb/kbuild-standalone/package.nix

diff --git a/pkgs/by-name/kb/kbuild-standalone/package.nix b/pkgs/by-name/kb/kbuild-standalone/package.nix
new file mode 100644
index 000000000000..c22578c53eed
--- /dev/null
+++ b/pkgs/by-name/kb/kbuild-standalone/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  autoreconfHook,
+  bison,
+  fetchFromGitHub,
+  flex,
+  ncurses,
+  pkg-config,
+}:
+let
+  version = "6.9";
+in
+stdenv.mkDerivation {
+  pname = "kbuild-standalone";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "WangNan0";
+    repo = "kbuild-standalone";
+    tag = "v${version}";
+    hash = "sha256-CsHRn91RmDWa4xBnQqH0F63Qsos1q/iKbLtMQ7ehHnc=";
+  };
+
+  strictDeps = true;
+
+  buildInputs = [
+    ncurses
+  ];
+
+  nativeBuildInputs = [
+    autoreconfHook
+    bison
+    flex
+    pkg-config
+  ];
+
+  preBuild = ''
+    mkdir -p $out/{lib/pkgconfig,share}
+
+    patchShebangs kbuild/_fixdep
+    cp kbuild-standalone.pc $out/lib/pkgconfig/
+    export PKG_CONFIG_PATH="$PKG_CONFIG_PATH:$out/lib/pkgconfig"
+
+    cp -r kbuild/ $out/share/kbuild-standalone/
+  '';
+
+  meta = {
+    description = "Standalone kconfig and kbuild";
+    homepage = "https://github.com/WangNan0/kbuild-standalone";
+    license = lib.licenses.gpl2;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ _3442 ];
+  };
+}
