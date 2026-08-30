From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] swiftPackages_ng.swiftly: init at 1.1.3
Date: Sun, 30 Aug 2026 03:43:15 +0000
Message-ID: <557896.patch.e7b6ee399e0f@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/e7b6ee399e0f3e3622dfb8e47bb2c237024fc620
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While not especially useful in Nixpkgs, users may want to install static
SDKs and toolchains using it.
---
 .../swift_ng/by-name/sw/swiftly/package.nix   | 59 +++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swiftly/package.nix

diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swiftly/package.nix b/pkgs/development/compilers/swift_ng/by-name/sw/swiftly/package.nix
new file mode 100644
index 000000000000..4afebbb30b05
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swiftly/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  fetchFromGitHub,
+  fetchSwiftPMDeps,
+  gitUpdater,
+  libarchive,
+  pkg-config,
+  stdenv,
+  swift,
+  swiftpm,
+  zlib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "swiftly";
+  version = "1.1.3";
+
+  src = fetchFromGitHub {
+    owner = "swiftlang";
+    repo = "swiftly";
+    tag = finalAttrs.version;
+    hash = "sha256-VFgmgo69Q4Y8Je0SMdB3jKGt9lNoVYAaUhSuK3RUkFE=";
+  };
+
+  swiftpmDeps = fetchSwiftPMDeps {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-1KfyrQXE1HaO9WsuskzgiiEZxM/oelp40Jwzr8xJEL4=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    swift
+    swiftpm
+  ]
+  # Required for libarchive.
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ pkg-config ];
+
+  buildInputs = [
+    zlib
+  ]
+  # Swiftly requires libarchive on Linux but not Darwin.
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ libarchive ];
+
+  doCheck = false; # Too many impure tests that fail. Need a mechanism to disable just those tests.
+
+  __structuredAttrs = true;
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = {
+    description = "Swift toolchain installer and manager";
+    mainProgram = "swiftly";
+    homepage = "https://github.com/swiftlang/swiftly";
+    platforms = lib.platforms.darwin ++ lib.platforms.linux;
+    license = lib.licenses.asl20;
+    teams = [ lib.teams.swift ];
+  };
+})
