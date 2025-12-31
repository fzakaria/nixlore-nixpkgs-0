From: "Louis Thevenet" <louis.tvnt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] superseedr: init at 0.9.29
Date: Wed, 31 Dec 2025 21:49:28 +0000
Message-ID: <475721.patch.3c4ed1da4dd4@nixpkgs.nixlore.dev>
In-Reply-To: <475721@nixpkgs.nixlore.dev>
References: <475721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475721/commits/3c4ed1da4dd41ebb3c45fbdcd76d0a5d69558eed
X-GitHub-Login: louis-thevenet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/superseedr/package.nix | 51 ++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/su/superseedr/package.nix

diff --git a/pkgs/by-name/su/superseedr/package.nix b/pkgs/by-name/su/superseedr/package.nix
new file mode 100644
index 000000000000..a76b51c18dda
--- /dev/null
+++ b/pkgs/by-name/su/superseedr/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  openssl,
+  pkg-config,
+  stdenv,
+  versionCheckHook,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "superseedr";
+  version = "0.9.29";
+
+  src = fetchFromGitHub {
+    owner = "Jagalite";
+    repo = "superseedr";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-EszIDtwteskQrD3GBmGsGBnmO+UGE7DSpER7CSSdR2U=";
+  };
+  cargoHash = "sha256-HfO+cbrM+WpZDTHB/W92U8EO0yswK4q02SuB3rTZJL4=";
+
+  buildInputs = [ openssl ];
+  nativeBuildInputs = [ pkg-config ];
+
+  # Skip tests accessing network stack
+  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    "--skip=networking::protocol::tests"
+    "--skip=torrent_manager::manager::resource_tests::test_cpu_hashing_is_non_blocking"
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "BitTorrent Client in your Terminal";
+    longDescription = ''
+      Superseedr is a modern Rust BitTorrent client featuring a
+      high-performance terminal UI, real-time swarm observability,
+      secure VPN-aware Docker setups, and zero manual network
+      configuration. It is fast, privacy-oriented, and built for both
+      desktop users and homelab/server workflows.
+    '';
+    homepage = "https://github.com/Jagalite/superseedr";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "superseedr";
+    maintainers = with lib.maintainers; [ louis-thevenet ];
+  };
+})
