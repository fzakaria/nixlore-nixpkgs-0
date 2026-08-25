From: "Corbin Wunderlich" <corbin@wcopy.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] sw: init at 0-unstable-2026-04-04
Date: Tue, 25 Aug 2026 18:42:52 +0000
Message-ID: <556488.patch.c01c5cbaa0b1@nixpkgs.nixlore.dev>
In-Reply-To: <556488@nixpkgs.nixlore.dev>
References: <556488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556488/commits/c01c5cbaa0b199a45a000d0600a4d73bd28e4e39
X-GitHub-Login: corbinwunderlich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/sw/package.nix | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/sw/sw/package.nix

diff --git a/pkgs/by-name/sw/sw/package.nix b/pkgs/by-name/sw/sw/package.nix
new file mode 100644
index 000000000000..7b310d1826fb
--- /dev/null
+++ b/pkgs/by-name/sw/sw/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+stdenv.mkDerivation {
+  pname = "sw";
+  version = "0-unstable-2026-04-04";
+
+  src = fetchFromGitHub {
+    owner = "pd2s";
+    repo = "sw";
+    rev = "fe226c9de2c5034eb13aa0d76ecf73d81fabdec0";
+    hash = "sha256-uWKJfJXVfUQrdThnBURloTLDQpn138wpIOHXKQg2E7c=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  buildPhase = ''
+    mkdir -p $out/include $out/lib64/pkgconfig
+
+    BUILD_PATH=/build HEADER_INSTALL_PATH=$out/include LIBRARY_INSTALL_PATH=$out/lib64 PKGCONFIG_INSTALL_PATH=$out/lib64/pkgconfig ./build.sh install
+  '';
+
+  meta = {
+    description = "Simple/suckless widgets";
+    homepage = "https://github.com/pd2s/sw";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.corbinwunderlich ];
+  };
+}
