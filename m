From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 67/82] open-apple-macros: init at 1.3.0
Date: Wed, 14 Oct 2026 12:58:13 +0000
Message-ID: <574002.patch.b79606cdfcae@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002/commits/b79606cdfcae3da5e87e65e46973165b2ed4f6d8
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/open-apple-macros/package.nix | 60 +++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/op/open-apple-macros/package.nix

diff --git a/pkgs/by-name/op/open-apple-macros/package.nix b/pkgs/by-name/op/open-apple-macros/package.nix
new file mode 100644
index 000000000000..24927ea1c11e
--- /dev/null
+++ b/pkgs/by-name/op/open-apple-macros/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  fetchFromGitHub,
+  fetchSwiftPMDeps,
+  stdenv,
+  swift,
+  swiftpm,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "open-apple-macros";
+  version = "1.3.0";
+
+  src = fetchFromGitHub {
+    owner = "xtool-org";
+    repo = "OpenAppleMacros";
+    tag = "v1.3.0";
+    hash = "sha256-qZQ3SH97bS/diA2gHOuVBlLgpNAeDW1IwebJLl2nN3M=";
+  };
+
+  strictDeps = true;
+
+  swiftpmDeps = fetchSwiftPMDeps {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-rjwdYAYV5j7yYXtyLFhaXkqyl0sKj50FA1XoHcgm9qo=";
+  };
+
+  nativeBuildInputs = [
+    swift
+    swiftpm
+  ];
+
+  postInstall =
+    # Put the plugin server at the expected location.
+    ''
+      declare -a supportedPlugins=(
+        FoundationModels
+        SwiftUI
+      )
+
+      mkdir -p "$out/libexec/swift"
+      mv "$out/bin" "$out/libexec/swift/plugins"
+
+      # Use stub libraries so that users need only specify the plugin path and plugin server.
+      mkdir -p "$out/lib/swift/host/plugins"
+      for plugin in "''${supportedPlugins[@]}"; do
+        touch "$out/lib/swift/host/plugins/lib''${plugin}Macros${stdenv.hostPlatform.extensions.sharedLibrary}"
+      done
+    '';
+
+  __structuredAttrs = true;
+
+  meta = {
+    homepage = "https://github.com/xtool-org/OpenAppleMacros";
+    description = "Open source reimplementation of Xcode-only Swift macros";
+    platforms = lib.platforms.darwin ++ lib.platforms.linux;
+    license = lib.licenses.mit;
+    teams = [ lib.teams.swift ];
+  };
+})
