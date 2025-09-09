From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] darwin.installBinaryPackage: init
Date: Tue, 09 Sep 2025 07:08:23 +0000
Message-ID: <441396.patch.9af8ce610e0b@nixpkgs.nixlore.dev>
In-Reply-To: <441396@nixpkgs.nixlore.dev>
References: <441396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441396/commits/9af8ce610e0bcb2a9a85913ad9a1e5b0a6a4a0ed
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../install-binary-package/unpack-dmg-pkg.sh  | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/os-specific/darwin/install-binary-package/unpack-dmg-pkg.sh

diff --git a/pkgs/os-specific/darwin/install-binary-package/unpack-dmg-pkg.sh b/pkgs/os-specific/darwin/install-binary-package/unpack-dmg-pkg.sh
new file mode 100644
index 000000000000..f81cf7286829
--- /dev/null
+++ b/pkgs/os-specific/darwin/install-binary-package/unpack-dmg-pkg.sh
@@ -0,0 +1,32 @@
+# shellcheck shell=bash
+unpackCmdHooks+=(unpackDmgPkg)
+unpackDmgPkg() {
+    case "$curSrc" in
+    *.dmg) unpackDmg "$curSrc" ;;
+    *.pkg) unpackPkg "$curSrc" ;;
+    *) return 1 ;;
+    esac
+}
+
+unpackDmg() {
+    _unpack "$1" "${2:-$pname}"
+}
+
+unpackPkg() {
+    # Extract files from Payload or Payload~ file contained in given pkg if any.
+    # Depending on how apps are packaged maxdepth might need to be adjusted
+    # or made adjustable
+    _unpack "$1" "${2:-$pname}"
+    (
+        cd "${2:-$pname}"
+        find . -name 'Payload*' -maxdepth 2 -print0 | xargs -0 -t -I % bsdtar -xf %
+    )
+}
+
+_unpack() {
+    # Exclude */Applications files from extraction as they may
+    # contain a dangerous link path, causing 7zz to error.
+    # Exclude *com.apple.provenance xattr files from extraction as they
+    # break an application's signature and notarization.
+    7zz x -bd -o"$2" -xr'!*/Applications' -xr'!*com.apple.provenance' "$1"
+}
