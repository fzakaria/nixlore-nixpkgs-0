From: "Patrizio Bekerle" <patrizio@bekerle.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tokstat: init at 0.5.0
Date: Mon, 16 Feb 2026 11:01:21 +0000
Message-ID: <490997.patch.8856b47851f0@nixpkgs.nixlore.dev>
In-Reply-To: <490997@nixpkgs.nixlore.dev>
References: <490997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490997/commits/8856b47851f092ccf3037922167f4503b751e449
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Patrizio Bekerle <patrizio@bekerle.com>
---
 pkgs/by-name/to/tokstat/package.nix | 56 +++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/to/tokstat/package.nix

diff --git a/pkgs/by-name/to/tokstat/package.nix b/pkgs/by-name/to/tokstat/package.nix
new file mode 100644
index 000000000000..4b6911afb78a
--- /dev/null
+++ b/pkgs/by-name/to/tokstat/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  installShellFiles,
+  openssl,
+  dbus,
+  stdenv,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "tokstat";
+  version = "0.5.0";
+
+  src = fetchFromGitHub {
+    owner = "pbek";
+    repo = "tokstat";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-J144les0gxAFt34+r2hcikIyLKm+A1p8zNg+FljZ41o=";
+  };
+
+  cargoHash = "sha256-llS2UrJ9B+JSNkBUYioEEbe36lGgIr3ifjBXgPhTRnE=";
+
+  nativeBuildInputs = [
+    pkg-config
+    installShellFiles
+  ];
+
+  buildInputs = [
+    openssl
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    dbus
+  ];
+
+  # For keyring support
+  PKG_CONFIG_PATH = lib.optionalString stdenv.hostPlatform.isLinux "${dbus.dev}/lib/pkgconfig";
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    # Generate shell completions
+    installShellCompletion --cmd tokstat \
+      --bash <($out/bin/tokstat --generate bash 2>/dev/null) \
+      --fish <($out/bin/tokstat --generate fish 2>/dev/null) \
+      --zsh <($out/bin/tokstat --generate zsh 2>/dev/null)
+  '';
+
+  meta = {
+    description = "CLI application to monitor token quotas across multiple AI providers";
+    homepage = "https://github.com/pbek/tokstat";
+    changelog = "https://github.com/pbek/tokstat/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ pbek ];
+    mainProgram = "tokstat";
+  };
+})
