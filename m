From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 68/82] darwin.xcode-macros: init at 27.0
Date: Wed, 14 Oct 2026 12:58:14 +0000
Message-ID: <574002.patch.81a5163af3cd@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002/commits/81a5163af3cd6fe4540f5add1c2ee441b7cee763
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/xc/xcode-macros/package.nix       | 43 +++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/os-specific/darwin/by-name/xc/xcode-macros/package.nix

diff --git a/pkgs/os-specific/darwin/by-name/xc/xcode-macros/package.nix b/pkgs/os-specific/darwin/by-name/xc/xcode-macros/package.nix
new file mode 100644
index 000000000000..c953bd48c2fa
--- /dev/null
+++ b/pkgs/os-specific/darwin/by-name/xc/xcode-macros/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  llvm,
+  swift,
+  xcode_27,
+  runCommand,
+}:
+
+# This should be kept in sync with the SDK used by Swift in Nixpkgs.
+runCommand "xcode-macros-27.0"
+  {
+    nativeBuildInputs = [ llvm ];
+    meta = {
+      description = "Swift macros shipped only with Xcode";
+      homepage = "https://developer.apple.com";
+      platforms = lib.platforms.darwin;
+      license = lib.licenses.unfree;
+      teams = [ lib.teams.swift ];
+    };
+  }
+  ''
+    pluginsPath=${lib.escapeShellArg xcode_27}/Contents/Developer/Platforms/MacOSX.platform/Developer/usr/lib/swift/host/plugins/
+
+    declare -a xcodeOnlyMacros=(
+      libAppIntentsMacros.dylib
+      libFoundationModelsMacros.dylib
+      libPreviewsMacros.dylib
+      libStateReportingMacros.dylib
+      libSwiftDataMacros.dylib
+      libSwiftUIMacros.dylib
+      libTipKitMacros.dylib
+    )
+    declare -a macroDylibs=(''${xcodeOnlyMacros[@]/#/$pluginsPath})
+
+    install -m644 -D -t "$out/lib/swift/host/plugins" "''${macroDylibs[@]}"
+
+    # We can’t replace the rpath with the full path in the store because there’s not enough room.
+    # Fortunately, there is enough room for `@loader_rpath/..`.
+    ln -s ${lib.escapeShellArg swift.swiftc}/lib/swift/host/*.dylib "$out/lib/swift/host"
+    for dylib in "$out/lib/swift/host/plugins"/*; do
+      llvm-install-name-tool "$dylib" -rpath '/usr/lib/swift' '@loader_path/..'
+    done
+  ''
