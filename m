From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bencher: init at 0.5.8
Date: Wed, 29 Oct 2025 06:11:14 +0000
Message-ID: <456672.patch.27b8f2d47024@nixpkgs.nixlore.dev>
In-Reply-To: <456672@nixpkgs.nixlore.dev>
References: <456672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456672/commits/27b8f2d470244187b497f83f67e8f4feb8f11f8a
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See #390884.
---
 pkgs/by-name/be/bencher/package.nix | 74 +++++++++++++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/be/bencher/package.nix

diff --git a/pkgs/by-name/be/bencher/package.nix b/pkgs/by-name/be/bencher/package.nix
new file mode 100644
index 000000000000..49370289a55d
--- /dev/null
+++ b/pkgs/by-name/be/bencher/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenv,
+
+  fetchFromGitHub,
+  rustPlatform,
+
+  fontconfig,
+  mold,
+  pkg-config,
+
+  withCli ? true,
+  withApi ? true,
+}:
+assert withCli || withApi;
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "bencher";
+  version = "0.5.8";
+
+  src = fetchFromGitHub {
+    owner = "bencherdev";
+    repo = "bencher";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Nz+j8Iwjy4Ziw/L8D7SK3AFRIWP4QQyu63mQnc7dh4o=";
+  };
+
+  cargoHash = "sha256-3jiBz1gWO9klTeXMqVL16qczJptPf9HVksitiGversI=";
+
+  cargoBuildFlags = lib.cli.toGNUCommandLine { } {
+    package =
+      lib.optionals withApi [
+        "bencher_api"
+      ]
+      ++ lib.optionals withCli [
+        "bencher_cli"
+      ];
+  };
+
+  # The default features include `plus` which has a custom license
+  buildNoDefaultFeatures = true;
+
+  # does dlopen() libfontconfig during tests and at runtime
+  RUSTFLAGS = lib.optionalString stdenv.targetPlatform.isElf "-C link-arg=-Wl,--add-needed,${fontconfig.lib}/lib/libfontconfig.so";
+
+  nativeBuildInputs = [
+    # .cargo/config.toml selects mold
+    mold
+    pkg-config
+  ];
+
+  buildInputs = [
+    fontconfig
+  ];
+
+  postInstall = ''
+    mv $out/bin/api $out/bin/bencher-api
+  '';
+
+  meta = {
+    description = "Suite of continuous benchmarking tools";
+    homepage = "https://bencher.dev";
+    changelog = "https://github.com/bencherdev/bencher/releases/tag/v${finalAttrs.version}";
+    license = [
+      lib.licenses.asl20
+      lib.licenses.mit
+    ];
+    maintainers = with lib.maintainers; [
+      flokli
+    ];
+    platforms = lib.platforms.unix;
+    mainProgram = "bencher";
+  };
+})
