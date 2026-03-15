From: "Daniel McCarney" <daniel@binaryparadox.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flamethrower: init at 0.12.0
Date: Sun, 15 Mar 2026 15:20:30 +0000
Message-ID: <500100.patch.53cb0be0f56a@nixpkgs.nixlore.dev>
In-Reply-To: <500100@nixpkgs.nixlore.dev>
References: <500100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500100/commits/53cb0be0f56a2d62fd0efe4e22c1956c2e43f0f3
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/DNS-OARC/flamethrower/releases/tag/v0.12.0
---
 pkgs/by-name/fl/flamethrower/package.nix | 60 ++++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/fl/flamethrower/package.nix

diff --git a/pkgs/by-name/fl/flamethrower/package.nix b/pkgs/by-name/fl/flamethrower/package.nix
new file mode 100644
index 000000000000..47c20e75a233
--- /dev/null
+++ b/pkgs/by-name/fl/flamethrower/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  gnutls,
+  ldns,
+  libuv,
+  nghttp2,
+  dohSupport ? true,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "flamethrower";
+  version = "0.12.0";
+
+  src = fetchFromGitHub {
+    owner = "DNS-OARC";
+    repo = "flamethrower";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-5L9Unt6EXOhvPltUMQXtwJyrQhRnb1XfxIB9s+WYg6Q=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    gnutls
+    ldns
+    libuv
+  ]
+  ++ lib.optionals dohSupport [
+    nghttp2
+  ];
+
+  mesonFlags = [
+    (lib.mesonBool "doh" dohSupport)
+  ];
+
+  meta = {
+    description = "DNS performance and functional testing utility";
+    longDescription = ''
+      Flamethrower is a small, fast, configurable tool for functional testing,
+      benchmarking, and stress testing DNS servers and networks. It supports
+      IPv4, IPv6, UDP, TCP, DoT, and DoH and has a modular system for
+      generating queries used in the tests.
+    '';
+    homepage = "https://github.com/DNS-OARC/flamethrower";
+    changelog = "https://github.com/DNS-OARC/flamethrower/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ cpu ];
+    mainProgram = "flame";
+    platforms = lib.platforms.unix;
+  };
+})
