From: "Brendan Cazier" <520246+cazier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nora: init at 1.3.3
Date: Sat, 10 Oct 2026 18:05:29 +0000
Message-ID: <572563.patch.9dd64d60bffd@nixpkgs.nixlore.dev>
In-Reply-To: <572563@nixpkgs.nixlore.dev>
References: <572563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572563/commits/9dd64d60bffd5328f6d076b4902abd8f60dc7a48
X-GitHub-Login: cazier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nora/package.nix | 63 ++++++++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/no/nora/package.nix

diff --git a/pkgs/by-name/no/nora/package.nix b/pkgs/by-name/no/nora/package.nix
new file mode 100644
index 000000000000..be885ac2ee98
--- /dev/null
+++ b/pkgs/by-name/no/nora/package.nix
@@ -0,0 +1,63 @@
+{
+  cacert,
+  fetchFromGitHub,
+  fetchurl,
+  lib,
+  gnused,
+  rustPlatform,
+  stdenv,
+  versionCheckHook,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "nora";
+  version = "1.3.3";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "getnora-io";
+    repo = "nora";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-KYK3y9Nf+DGqjc7UCabwwzjfwo5WXVf625aL30j9U+o=";
+  };
+  cargoHash = "sha256-q4Y4IOLM+NCo232AeMmR93zMeEKgxoePfrup/dA6giA=";
+
+  postPatch = ''
+    ${gnused}/bin/sed -i '/"fuzz"/d' Cargo.toml
+  '';
+
+  preCheck = ''
+    rm -rf target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/build/
+  '';
+
+  cargoBuildFlags = [
+    "-p"
+    "nora-registry"
+  ];
+
+  env.SWAGGER_UI_DOWNLOAD_URL =
+    let
+      swaggerUi = fetchurl {
+        url = "https://github.com/swagger-api/swagger-ui/archive/refs/tags/v5.17.14.zip";
+        hash = "sha256-SBJE0IEgl7Efuu73n3HZQrFxYX+cn5UU5jrL4T5xzNw=";
+      };
+    in
+    "file://${swaggerUi}";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  doCheck = true;
+  doInstallCheck = true;
+
+  meta = {
+    description = "NORA Artifact Registry";
+    longDescription = "Lightweight multi-format artifact registry supporting Docker, Maven, npm, and more.";
+    homepage = "https://github.com/getnora-io/nora";
+    changelog = "https://github.com/getnora-io/nora/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    mainProgram = "nora";
+    maintainers = with lib.maintainers; [
+      cazier
+    ];
+  };
+})
