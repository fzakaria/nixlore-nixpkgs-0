From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bark-wallet: init at 0.7.1
Date: Thu, 15 Oct 2026 09:12:47 +0000
Message-ID: <574362.patch.63b5497ae61d@nixpkgs.nixlore.dev>
In-Reply-To: <574362@nixpkgs.nixlore.dev>
References: <574362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574362/commits/63b5497ae61d31fe0e6e4b222c4b09a7c07a53a8
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bark-wallet/package.nix | 88 +++++++++++++++++++++++++
 1 file changed, 88 insertions(+)
 create mode 100644 pkgs/by-name/ba/bark-wallet/package.nix

diff --git a/pkgs/by-name/ba/bark-wallet/package.nix b/pkgs/by-name/ba/bark-wallet/package.nix
new file mode 100644
index 000000000000..832410a2ccc0
--- /dev/null
+++ b/pkgs/by-name/ba/bark-wallet/package.nix
@@ -0,0 +1,88 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitLab,
+  pkg-config,
+  protobuf,
+  openssl,
+  sqlite,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "bark-wallet";
+  version = "0.7.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitLab {
+    owner = "ark-bitcoin";
+    repo = "bark";
+    tag = "bark-${finalAttrs.version}";
+    hash = "sha256-nHoMhOqAVPjMePqKrJLuZxBIjHstA+AHLc0b/T/pnfQ=";
+  };
+
+  cargoHash = "sha256-Wsr4QIjY6HWvIW5y4H4p0rGllP9cQF0kHlw12kPLstM=";
+
+  # Disable barkd's default Swagger UI feature, whose build script downloads
+  # web assets. Re-enable native TLS roots, the other bark-cli default feature.
+  buildNoDefaultFeatures = true;
+  buildFeatures = [ "bark-cli/tls-native-roots" ];
+
+  cargoBuildFlags = [
+    "--package=bark-cli"
+    "--package=bark-server"
+    "--bin=bark"
+    "--bin=barkd"
+    "--bin=captaind"
+    "--bin=watchmand"
+  ];
+
+  # The separate ark-testing workspace member needs running Bitcoin,
+  # Lightning and PostgreSQL daemons. Run the CLI and server unit tests.
+  cargoTestFlags = [
+    "--package=bark-cli"
+    "--package=bark-server"
+    "--lib"
+    "--bins"
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    protobuf
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs = [
+    openssl
+    sqlite
+  ];
+
+  env = {
+    BARK_VERSION = finalAttrs.version;
+    SERVER_VERSION = finalAttrs.version;
+    GIT_HASH = finalAttrs.src.rev;
+    OPENSSL_NO_VENDOR = true;
+  };
+
+  doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    for program in bark barkd captaind watchmand; do
+      "$out/bin/$program" --version | grep -F '${finalAttrs.version}'
+    done
+
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    description = "Bitcoin Ark wallet and server built by Second";
+    homepage = "https://gitlab.com/ark-bitcoin/bark";
+    changelog = "https://gitlab.com/ark-bitcoin/bark/-/releases/bark-${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ prusnak ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    mainProgram = "bark";
+  };
+})
