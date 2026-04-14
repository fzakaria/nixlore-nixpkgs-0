From: =?utf-8?q?Kristoffer_Plagborg_Bak_S=C3=B8rensen?= <kristoffer.plagborgbak.soerensen@beumer.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rfc_reader: init at 0.11.2
Date: Tue, 14 Apr 2026 13:31:40 +0000
Message-ID: <509973.patch.51d3249aa762@nixpkgs.nixlore.dev>
In-Reply-To: <509973@nixpkgs.nixlore.dev>
References: <509973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509973/commits/51d3249aa76288e6f991d09fdafa75cec7b131e7
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rf/rfc_reader/package.nix | 45 ++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/rf/rfc_reader/package.nix

diff --git a/pkgs/by-name/rf/rfc_reader/package.nix b/pkgs/by-name/rf/rfc_reader/package.nix
new file mode 100644
index 000000000000..89d9c5aea574
--- /dev/null
+++ b/pkgs/by-name/rf/rfc_reader/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rfc_reader";
+  version = "0.11.2";
+
+  src = fetchFromGitHub {
+    owner = "ozan2003";
+    repo = "rfc_reader";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Hm8BVIMxRlyiVptvuS8vk2eO3hHboj5CRefWcMEhzvs=";
+  };
+
+  cargoHash = "sha256-ro0BVMbShxo/EsPBOCBOgYDsOkDnxpyTZlk2eAJ2IWA=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "TUI RFC viewer";
+    homepage = "https://github.com/ozan2003/rfc_reader";
+    changelog = "https://github.com/ozan2003/rfc_reader/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kpbaks ];
+    mainProgram = "rfc_reader";
+  };
+})
