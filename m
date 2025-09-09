From: =?utf-8?q?Martin_Ha=CC=88cker?= <spamfaenger@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] darwin.installBinaryPackage: add tests
Date: Tue, 09 Sep 2025 07:08:24 +0000
Message-ID: <441396.patch.641eec516964@nixpkgs.nixlore.dev>
In-Reply-To: <441396@nixpkgs.nixlore.dev>
References: <441396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441396/commits/641eec51696447966fe0312c0a69c96366d7dbc2
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../install-binary-package/tests/default.nix  | 33 ++++++++++++++++++
 .../tests/dmg-based-package.nix               | 27 +++++++++++++++
 .../tests/pkg-based-package.nix               | 34 +++++++++++++++++++
 .../tests/tar.xz-based-package.nix            | 28 +++++++++++++++
 .../tests/zip-based-package.nix               | 28 +++++++++++++++
 pkgs/test/default.nix                         |  4 +++
 6 files changed, 154 insertions(+)
 create mode 100644 pkgs/os-specific/darwin/install-binary-package/tests/default.nix
 create mode 100644 pkgs/os-specific/darwin/install-binary-package/tests/dmg-based-package.nix
 create mode 100644 pkgs/os-specific/darwin/install-binary-package/tests/pkg-based-package.nix
 create mode 100644 pkgs/os-specific/darwin/install-binary-package/tests/tar.xz-based-package.nix
 create mode 100644 pkgs/os-specific/darwin/install-binary-package/tests/zip-based-package.nix

diff --git a/pkgs/os-specific/darwin/install-binary-package/tests/default.nix b/pkgs/os-specific/darwin/install-binary-package/tests/default.nix
new file mode 100644
index 000000000000..ec3f49009ff5
--- /dev/null
+++ b/pkgs/os-specific/darwin/install-binary-package/tests/default.nix
@@ -0,0 +1,33 @@
+# Execute with $ nix-build --attr darwin.installBinaryPackageTests
+{
+  callPackage,
+  runCommand,
+  nix,
+  lib,
+}:
+let
+  mkTest =
+    package-path: expected-hash:
+    let
+      package = callPackage package-path { };
+    in
+    runCommand "testing ${package.pname}" { } ''
+      mkdir $out # satisfy mkDerivation contract
+      actualHash=$(${lib.getExe' nix "nix-hash"} --type sha256 --sri ${package})
+
+      if [ "$actualHash" != "${expected-hash}" ]; then
+        echo error: hash mismatch in darwin.installBinaryApplication test for package ${package-path}:
+        echo "specified: ${expected-hash}"
+        echo "   got:    $actualHash"
+
+        find ${package} -maxdepth 2 | head -100
+        exit 1
+      fi
+    '';
+in
+{
+  dmg = mkTest ./dmg-based-package.nix "sha256-Jfukle/bUwy0X/okdL8x1HxmmF7+AVjNjuwyEbqkY90=";
+  pkg = mkTest ./pkg-based-package.nix "sha256-ZD1Zycaj69daNaC87cz9NEk9HBT5fhHtjHRmu2HeE10=";
+  tar-xz = mkTest ./tar.xz-based-package.nix "sha256-uO38VmlD9rKjGazOSfFTiw3jLBZUHyNq5j+ohKvaQgM=";
+  zip = mkTest ./zip-based-package.nix "sha256-wzYAppeBgRiXVktOHYc/QX0FIwo9WgtNXlmG444AHgE=";
+}
diff --git a/pkgs/os-specific/darwin/install-binary-package/tests/dmg-based-package.nix b/pkgs/os-specific/darwin/install-binary-package/tests/dmg-based-package.nix
new file mode 100644
index 000000000000..dd8adccb02a5
--- /dev/null
+++ b/pkgs/os-specific/darwin/install-binary-package/tests/dmg-based-package.nix
@@ -0,0 +1,27 @@
+{
+  fetchurl,
+  lib,
+  darwin,
+}:
+darwin.installBinaryPackage rec {
+  pname = "iChm";
+  version = "1.5.2";
+  src = fetchurl {
+    url = "https://github.com/vit9696/iChm/releases/download/1.5.2/iChm-${version}-RELEASE.dmg";
+    hash = "sha256-JjDQXwhfJDJOtnIBMa9zg1jdAeqeUAuwFoY1LGeflvA=";
+  };
+
+  sourceRoot = "iChm";
+  appName = "iChm.app";
+
+  meta = with lib; {
+    description = "CHM reader for macOS";
+    longDescription = ''
+      iChm is a chm (Compiled HTML Help) file reader for macOS 10.9 and newer.
+    '';
+    homepage = "https://github.com/vit9696/iChm";
+    downloadPage = "https://github.com/vit9696/iChm/releases";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ dwt ];
+  };
+}
diff --git a/pkgs/os-specific/darwin/install-binary-package/tests/pkg-based-package.nix b/pkgs/os-specific/darwin/install-binary-package/tests/pkg-based-package.nix
new file mode 100644
index 000000000000..af10a5d193ce
--- /dev/null
+++ b/pkgs/os-specific/darwin/install-binary-package/tests/pkg-based-package.nix
@@ -0,0 +1,34 @@
+{
+  fetchurl,
+  lib,
+  darwin,
+}:
+darwin.installBinaryPackage rec {
+  pname = "wire-desktop";
+  version = "3.40.5285";
+  src = fetchurl {
+    url = "https://github.com/wireapp/wire-desktop/releases/download/macos%2F${version}/Wire.pkg";
+    hash = "sha256-pcWB3irdPyDj55dWmNyc+oThVGgHtIu//EAk1k/56is=";
+  };
+
+  appName = "Wire.app";
+
+  meta = with lib; {
+    description = "Modern, secure messenger for everyone";
+    longDescription = ''
+      Wire Personal is a secure, privacy-friendly messenger. It combines useful
+      and fun features, audited security, and a beautiful, distinct user
+      interface.  It does not require a phone number to register and chat.
+
+        * End-to-end encrypted chats, calls, and files
+        * Crystal clear voice and video calling
+        * File and screen sharing
+        * Timed messages and chats
+        * Synced across your phone, desktop and tablet
+    '';
+    homepage = "https://wire.com/";
+    downloadPage = "https://wire.com/download/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with maintainers; [ dwt ];
+  };
+}
diff --git a/pkgs/os-specific/darwin/install-binary-package/tests/tar.xz-based-package.nix b/pkgs/os-specific/darwin/install-binary-package/tests/tar.xz-based-package.nix
new file mode 100644
index 000000000000..9915df09a07d
--- /dev/null
+++ b/pkgs/os-specific/darwin/install-binary-package/tests/tar.xz-based-package.nix
@@ -0,0 +1,28 @@
+{
+  fetchzip,
+  lib,
+  darwin,
+}:
+darwin.installBinaryPackage rec {
+  pname = "Sequential";
+  version = "2.6.0";
+  src = fetchzip {
+    url = "https://github.com/chuchusoft/Sequential/releases/download/v${version}/Sequential.app.2024-09-07.14.59.00.tar.xz";
+    hash = "sha256-yLcwI0aluMVzUl6eNnS4ZBzp/omebNmqvNXdgY8hcTk=";
+  };
+
+  sourceRoot = "";
+  appName = "Sequential.app";
+
+  meta = with lib; {
+    description = "macOS comic reader";
+    longDescription = ''
+      A macOS native comic reader and image viewer [CBR CBZ RAR ZIP PDF] now updated
+      and built for Intel and Apple Silicon Macs running 10.14 (Intel) or 11.4 (Apple Silicon) or later.
+    '';
+    homepage = "https://github.com/chuchusoft/Sequential/";
+    downloadPage = "${meta.homepage}/releases";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ dwt ];
+  };
+}
diff --git a/pkgs/os-specific/darwin/install-binary-package/tests/zip-based-package.nix b/pkgs/os-specific/darwin/install-binary-package/tests/zip-based-package.nix
new file mode 100644
index 000000000000..f71fd16cf274
--- /dev/null
+++ b/pkgs/os-specific/darwin/install-binary-package/tests/zip-based-package.nix
@@ -0,0 +1,28 @@
+{
+  fetchzip,
+  lib,
+  darwin,
+}:
+darwin.installBinaryPackage rec {
+  pname = "Simple-Comic";
+  version = "1.9.9";
+  src = fetchzip {
+    url = "https://github.com/MaddTheSane/Simple-Comic/releases/download/App-Store-${version}/Simple.Comic.${version}.zip";
+    hash = "sha256-TCNTb8elcrKPEkr7WeuUBgMZ5EUyIKc1v++M81Hz5IA=";
+    stripRoot = false;
+  };
+
+  sourceRoot = "";
+  appName = "Simple Comic.app";
+
+  meta = with lib; {
+    description = "macOS comic viewer";
+    longDescription = ''
+      Simple Comic is a streamlined comic viewer for macOS.
+    '';
+    homepage = "https://github.com/MaddTheSane/Simple-Comic/";
+    downloadPage = "${meta.homepage}/releases";
+    license = licenses.mit;
+    maintainers = with maintainers; [ dwt ];
+  };
+}
diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index 7d2f55ea440a..1720b3743f51 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -127,6 +127,10 @@ with pkgs;
 
   compress-drv = callPackage ../build-support/compress-drv/test.nix { };
 
+  darwin.installBinaryPackage = recurseIntoAttrs (
+    callPackage ../os-specific/darwin/install-binary-package/tests { }
+  );
+
   fetchurl = recurseIntoAttrs (callPackages ../build-support/fetchurl/tests.nix { });
   fetchtorrent = recurseIntoAttrs (callPackages ../build-support/fetchtorrent/tests.nix { });
   fetchpatch = recurseIntoAttrs (callPackages ../build-support/fetchpatch/tests.nix { });
