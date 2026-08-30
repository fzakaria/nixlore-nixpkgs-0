From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] swiftPackages_ng.swift-cmark: init at 0.8.0
Date: Sun, 30 Aug 2026 03:42:27 +0000
Message-ID: <557896.patch.b2f39c4a7e62@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/b2f39c4a7e6235fb737be40be8c74351a988bbf7
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Swift requires its own fork of cmark. It doesn’t need a Swift compiler,
so it can be introduced separately from the commit that adds it.
---
 .../by-name/sw/swift-cmark/package.nix        | 44 +++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swift-cmark/package.nix

diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift-cmark/package.nix b/pkgs/development/compilers/swift_ng/by-name/sw/swift-cmark/package.nix
new file mode 100644
index 000000000000..c6464db67e6b
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift-cmark/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  cmake,
+  fetchFromGitHub,
+  gitUpdater,
+  ninja,
+  stdenv,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "swift-cmark";
+  version = "0.8.0";
+
+  src = fetchFromGitHub {
+    owner = "swiftlang";
+    repo = "swift-cmark";
+    tag = finalAttrs.version;
+    hash = "sha256-0pyZ5yQRsbiKwz2XT8N6dMwCLcmM28qQOrxHcV6uH7g=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+
+  passthru.updateScript = gitUpdater { };
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "CommonMark parsing and rendering library";
+    homepage = "https://github.com/swiftlang/swift-cmark";
+    platforms = lib.platforms.unix ++ lib.platforms.windows ++ lib.platforms.wasi;
+    license = [
+      lib.licenses.bsd2
+      lib.licenses.mit
+    ];
+    teams = [ lib.teams.swift ];
+  };
+})
