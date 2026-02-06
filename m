From: "mksafavi" <mksafavi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] socks-to-http-proxy: init at 0.5.0
Date: Fri, 06 Feb 2026 16:40:23 +0000
Message-ID: <487682.patch.71f72d2e39ab@nixpkgs.nixlore.dev>
In-Reply-To: <487682@nixpkgs.nixlore.dev>
References: <487682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487682/commits/71f72d2e39ab9875e9ed5d9127cc25b47b15f773
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../so/socks-to-http-proxy/package.nix        | 50 +++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/so/socks-to-http-proxy/package.nix

diff --git a/pkgs/by-name/so/socks-to-http-proxy/package.nix b/pkgs/by-name/so/socks-to-http-proxy/package.nix
new file mode 100644
index 000000000000..28364a3d3b52
--- /dev/null
+++ b/pkgs/by-name/so/socks-to-http-proxy/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  openssl,
+  pkg-config,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+let
+  version = "0.5.0";
+in
+rustPlatform.buildRustPackage {
+  pname = "socks-to-http-proxy";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "KaranGauswami";
+    repo = "socks-to-http-proxy";
+    tag = "v${version}";
+    hash = "sha256-adtrGMkYueplW6rJ+pK+6+LaMU++YeV48m2Ntliqsy4=";
+  };
+
+  cargoHash = "sha256-jR0uX/edFby9OYCF0HVkRDT3fiz4bI3yGr8Yc3IlnRM=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+  ];
+
+  doCheck = false; # Skip network tests
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Converts SOCKS5 proxy into HTTP proxy";
+    homepage = "https://github.com/KaranGauswami/socks-to-http-proxy";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mksafavi ];
+    mainProgram = "sthp";
+  };
+}
