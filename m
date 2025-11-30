From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] numr: init at 0.1.7
Date: Sun, 30 Nov 2025 09:44:54 +0000
Message-ID: <466514.patch.abad9263d870@nixpkgs.nixlore.dev>
In-Reply-To: <466514@nixpkgs.nixlore.dev>
References: <466514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466514/commits/abad9263d8704d4798f710d7ee7676e61ee8712d
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/nu/numr/package.nix | 50 ++++++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/nu/numr/package.nix

diff --git a/pkgs/by-name/nu/numr/package.nix b/pkgs/by-name/nu/numr/package.nix
new file mode 100644
index 000000000000..1fd78bbc4481
--- /dev/null
+++ b/pkgs/by-name/nu/numr/package.nix
@@ -0,0 +1,50 @@
+{
+  stdenv,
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
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-tDQxDU/CrzZvXjsVSkUtDHX53WddFt6G8RBrHd8mXyg=";
+  };
+
+  cargoHash = "sha256-4Ig35ev3L2Sr8m4JsQVv/3lSLDc9RxSFMYeI+N+Wg7A=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    openssl
+  ];
+
+  env.OPENSSL_NO_VENDOR = true;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    description = "Text calculator inspired by Numi - natural language expressions, variables, unit conversions";
+    homepage = "https://github.com/nasedkinpv/numr";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      matthiasbeyer
+    ];
+    mainProgram = "numr";
+  };
+})
