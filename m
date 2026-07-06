From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bichon: init at 1.6.2
Date: Mon, 06 Jul 2026 20:56:22 +0000
Message-ID: <539073.patch.f9ae7623d765@nixpkgs.nixlore.dev>
In-Reply-To: <539073@nixpkgs.nixlore.dev>
References: <539073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539073/commits/f9ae7623d765b9e14668df051b331082c6492370
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bichon/package.nix | 78 ++++++++++++++++++++++++++++++
 1 file changed, 78 insertions(+)
 create mode 100644 pkgs/by-name/bi/bichon/package.nix

diff --git a/pkgs/by-name/bi/bichon/package.nix b/pkgs/by-name/bi/bichon/package.nix
new file mode 100644
index 000000000000..48ac631c8013
--- /dev/null
+++ b/pkgs/by-name/bi/bichon/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  fetchPnpmDeps,
+  pnpm,
+  pnpmConfigHook,
+  nodejs,
+  openssl,
+  pkg-config,
+  versionCheckHook,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "bichon";
+  version = "1.6.2";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "rustmailer";
+    repo = "bichon";
+    tag = finalAttrs.version;
+    hash = "sha256-a8BAO93eI2eiFwmvMqUsgL1KZ11X3qg/r/Iw6ckMSTs=";
+  };
+
+  cargoHash = "sha256-GC/2bswme76bAFRCsBHFi3lWnYx5x5H58emCmkiyKfE=";
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    sourceRoot = "${finalAttrs.src.name}/web";
+    fetcherVersion = 4;
+    hash = "sha256-Ax8z1sjt8v6XOenhw7eRuEEo0huPv9fbcfzqc8RxJEc=";
+  };
+  pnpmRoot = "web";
+
+  nativeBuildInputs = [
+    nodejs
+    pnpmConfigHook
+    pnpm
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+  ];
+
+  env.GIT_HASH = finalAttrs.src.rev;
+
+  preBuild = ''
+    # Build web frontend before rust build
+    pushd web
+    pnpm run build
+    popd
+
+    # Just sets the GIT_HASH variable for builds, we set it above so we don't need git
+    rm crates/server/build.rs
+  '';
+
+  # The tests are flaky and some require the network
+  doCheck = false;
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  # `bichon-server` doesn't have a `--version` option but `bichon-cli` does.
+  versionCheckProgram = "${placeholder "out"}/bin/bichon-cli";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/rustmailer/bichon/releases/tag/${finalAttrs.version}";
+    description = "Lightweight, high-performance Rust email archiver with WebUI";
+    homepage = "https://github.com/rustmailer/bichon";
+    license = with lib.licenses; [ agpl3Only ];
+    maintainers = with lib.maintainers; [ pyrox0 ];
+    mainProgram = "bichon-server";
+    platforms = lib.platforms.linux;
+  };
+})
