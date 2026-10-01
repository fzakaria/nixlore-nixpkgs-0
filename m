From: "kleinbem" <martin.kleinberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] buzz-relay: init at 0.1.0-unstable-2026-10-03
Date: Thu, 01 Oct 2026 19:56:56 +0000
Message-ID: <569154.patch.ca59fa656bda@nixpkgs.nixlore.dev>
In-Reply-To: <569154@nixpkgs.nixlore.dev>
References: <569154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569154/commits/ca59fa656bdac463eec1eff5fe214125f962b1c4
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: kleinbem <martin.kleinberger@gmail.com>
---
 pkgs/by-name/bu/buzz-relay/package.nix | 82 ++++++++++++++++++++++++++
 1 file changed, 82 insertions(+)
 create mode 100644 pkgs/by-name/bu/buzz-relay/package.nix

diff --git a/pkgs/by-name/bu/buzz-relay/package.nix b/pkgs/by-name/bu/buzz-relay/package.nix
new file mode 100644
index 000000000000..4e9467e3f888
--- /dev/null
+++ b/pkgs/by-name/bu/buzz-relay/package.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  cmake,
+  pkg-config,
+  perl,
+  protobuf,
+  openssl,
+  bash,
+  git,
+  makeWrapper,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "buzz-relay";
+  version = "0.1.0-unstable-2026-10-03";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "block";
+    repo = "buzz";
+    rev = "e982f70fba29cdaa9a8378f118a0e498537bd8db";
+    hash = "sha256-P64V50KiTBwDmsEZDpF+MDWztpqog+SI6s5wL+b6YtI=";
+  };
+
+  cargoHash = "sha256-9EwiWYHgvjt2l8q/QhgTU9LzNVevS1jwoQA4pZG+GAA=";
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    perl
+    protobuf
+    makeWrapper
+  ];
+
+  buildInputs = [ openssl ];
+
+  postPatch = ''
+    substituteInPlace crates/buzz-relay/src/api/git/hook.rs \
+      --replace-fail '#!/usr/bin/env bash' '#!${lib.getExe bash}'
+  '';
+
+  # cmake is only used by dependency build scripts; avoid overriding cargo configurePhase
+  dontUseCmakeConfigure = true;
+
+  cargoBuildFlags = [
+    "--package=buzz-relay"
+    "--package=buzz-admin"
+    "--package=buzz-pair-relay"
+  ];
+
+  # Full workspace tests require live Postgres, Redis, and S3 services
+  doCheck = false;
+
+  preBuild = ''
+    # Remap transient Nix build paths for reproducible output.
+    export RUSTFLAGS="--remap-path-prefix=$NIX_BUILD_TOP=/build ''${RUSTFLAGS:-}"
+    export NIX_CFLAGS_COMPILE="-ffile-prefix-map=$NIX_BUILD_TOP=/build ''${NIX_CFLAGS_COMPILE:-}"
+  '';
+
+  postInstall = ''
+    wrapProgram $out/bin/buzz-relay \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          git
+          bash
+        ]
+      }
+  '';
+
+  meta = {
+    description = "Relay server, admin CLI, and pairing relay for the Buzz decentralized workspace";
+    homepage = "https://github.com/block/buzz";
+    license = lib.licenses.asl20;
+    mainProgram = "buzz-relay";
+    maintainers = with lib.maintainers; [ kleinbem ];
+    platforms = lib.platforms.linux;
+  };
+}
