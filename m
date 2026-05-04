From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustfs: init at 1.0.0-beta.2
Date: Mon, 04 May 2026 18:29:53 +0000
Message-ID: <516598.patch.a24759cc0a7f@nixpkgs.nixlore.dev>
In-Reply-To: <516598@nixpkgs.nixlore.dev>
References: <516598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516598/commits/a24759cc0a7f43ac3dee42c2dace71372223e9e8
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rustfs/package.nix | 106 +++++++++++++++++++++++++++++
 1 file changed, 106 insertions(+)
 create mode 100644 pkgs/by-name/ru/rustfs/package.nix

diff --git a/pkgs/by-name/ru/rustfs/package.nix b/pkgs/by-name/ru/rustfs/package.nix
new file mode 100644
index 000000000000..4473f21033b5
--- /dev/null
+++ b/pkgs/by-name/ru/rustfs/package.nix
@@ -0,0 +1,106 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  fetchPnpmDeps,
+  pkg-config,
+  protobuf,
+  flatbuffers,
+  nodejs_22,
+  pnpm_10_29_2,
+  pnpmConfigHook,
+  openssl,
+  systemd,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rustfs";
+  version = "1.0.0-beta.4";
+  __structuredAttrs = true;
+  __darwinAllowLocalNetworking = true;
+
+  src = fetchFromGitHub {
+    owner = "rustfs";
+    repo = "rustfs";
+    tag = finalAttrs.version;
+    hash = "sha256-1GBOq6PUk/FmvgL8otFHBMS+gT5obiGDXnEVYhVbQuw=";
+  };
+
+  frontend = stdenv.mkDerivation (finalAttrs': {
+    pname = "${finalAttrs.pname}-console";
+    version = "0.1.7";
+
+    src = fetchFromGitHub {
+      owner = "rustfs";
+      repo = "console";
+      tag = "v${finalAttrs'.version}";
+      hash = "sha256-CBlfNNA4e2zXDCipMvLGWCH+DIH0JUjc+/mp3yjb16I=";
+    };
+
+    pnpmDeps = fetchPnpmDeps {
+      inherit (finalAttrs') pname version src;
+      pnpm = pnpm_10_29_2;
+      fetcherVersion = 3;
+      hash = "sha256-CYu8lRRfY9deBgFu4pV59jDWcmqDWndvSHtYX/Y8fkc=";
+    };
+
+    nativeBuildInputs = [
+      nodejs_22
+      pnpmConfigHook
+      pnpm_10_29_2
+    ];
+
+    buildPhase = ''
+      runHook preBuild
+      pnpm run build
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+      cp -r out/. $out/
+      runHook postInstall
+    '';
+  });
+
+  cargoHash = "sha256-RuQb3k/0wm8ginhw/09ZDz22JdoYtDSwsOo07p4n03M=";
+  buildAndTestSubdir = "rustfs";
+
+  nativeBuildInputs = [
+    flatbuffers
+    pkg-config
+    protobuf
+  ];
+
+  buildInputs = [
+    openssl
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    systemd
+  ];
+
+  # Upstream enables Tokio's io-uring feature in the workspace and carries the
+  # same flag in .cargo/config.toml; Tokio requires this cfg at compile time.
+  env.RUSTFLAGS = "--cfg tokio_unstable";
+
+  # Faulty test-case, remove in next version.
+  checkFlags = [
+    "--skip=storage::concurrent_get_object_test::tests::test_concurrent_request_tracking"
+  ];
+
+  postPatch = ''
+    mkdir -p rustfs/static
+    cp -r ${finalAttrs.frontend}/. rustfs/static/
+  '';
+
+  meta = {
+    description = "S3-compatible object storage server written in Rust";
+    homepage = "https://github.com/rustfs/rustfs";
+    changelog = "https://github.com/rustfs/rustfs/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ philocalyst ];
+    mainProgram = "rustfs";
+    platforms = lib.platforms.unix;
+  };
+})
