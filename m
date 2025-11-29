From: "chillcicada" <2210227279@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] numr: init at 0.1.7
Date: Sat, 29 Nov 2025 14:27:36 +0000
Message-ID: <466282.patch.221a30506df2@nixpkgs.nixlore.dev>
In-Reply-To: <466282@nixpkgs.nixlore.dev>
References: <466282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466282/commits/221a30506df23c9fd24ca2526763a1c9eddbf02b
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/numr/package.nix | 46 ++++++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/nu/numr/package.nix

diff --git a/pkgs/by-name/nu/numr/package.nix b/pkgs/by-name/nu/numr/package.nix
new file mode 100644
index 000000000000..74a08b0fc312
--- /dev/null
+++ b/pkgs/by-name/nu/numr/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "numr";
+  version = "0.1.7";
+
+  src = fetchFromGitHub {
+    owner = "nasedkinpv";
+    repo = "numr";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-tDQxDU/CrzZvXjsVSkUtDHX53WddFt6G8RBrHd8mXyg=";
+  };
+
+  cargoHash = "sha256-4Ig35ev3L2Sr8m4JsQVv/3lSLDc9RxSFMYeI+N+Wg7A=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ openssl ];
+
+  env.OPENSSL_NO_VENDOR = true;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Text calculator for natural language expressions with a vim-style TUI";
+    longDescription = ''
+      Text calculator inspired by Numi - natural language expressions, variables, unit conversions.
+    '';
+    homepage = "https://github.com/nasedkinpv/numr";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ chillcicada ];
+    mainProgram = "numr";
+  };
+})
