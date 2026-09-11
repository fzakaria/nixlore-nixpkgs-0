From: "&lt;3" <r@e926.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] evolis-card-printer: init at 4.12.8
Date: Fri, 11 Sep 2026 23:24:41 +0000
Message-ID: <562424.patch.b8d6aea4ac6c@nixpkgs.nixlore.dev>
In-Reply-To: <562424@nixpkgs.nixlore.dev>
References: <562424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562424/commits/b8d6aea4ac6cbb1dd49326770b1a0ecc3ef0ed4a
X-GitHub-Login: kleiner3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ev/evolis-card-printer/package.nix        | 51 +++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/ev/evolis-card-printer/package.nix

diff --git a/pkgs/by-name/ev/evolis-card-printer/package.nix b/pkgs/by-name/ev/evolis-card-printer/package.nix
new file mode 100644
index 000000000000..9b5bc3b5f6df
--- /dev/null
+++ b/pkgs/by-name/ev/evolis-card-printer/package.nix
@@ -0,0 +1,51 @@
+{
+  stdenv,
+  fetchurl,
+
+  lib,
+  cups,
+  dpkg,
+  autoPatchelfHook,
+}:
+
+stdenv.mkDerivation {
+  pname = "evolis-card-printer";
+  version = "4.12.8"; # driver version
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchurl {
+    # archive.org used as mirror as evolis does not provide simple download links
+    # original copies can be optained at https://myplace.evolis.com/s/product/pebble-4/01t5p00000CXScZAAX?language=en_US&tabset-100fe=2
+    # deb drivers have weird problems described on archive.org page
+    # TLDR: use portrait as landscape and vice versa
+
+    url = "https://archive.org/download/evolisprinter-4.12.8.8/64%20bit%20version%20-%20evolisprinter-4.12.8.8.amd64.deb";
+    hash = "sha256-xldAk9FunkIcStu6hAS6onlRS3JdWIVftkbj8Bxtx8c=";
+  };
+
+  nativeBuildInputs = [
+    dpkg
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    cups
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    cp -r usr $out
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Evolis printer drivers, for Pebble, Badgy, Dualys, Primacy, Quantum, Securion, Tattoo, Tatoo2 and Zenus card printers";
+    homepage = "https://myplace.evolis.com/s/product/pebble-4/01t5p00000CXScZAAX?language=en_US&tabset-100fe=2";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [
+      kleiner3
+    ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
