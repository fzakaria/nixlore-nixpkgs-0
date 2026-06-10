From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rs-lxmf: init at 0.9.2
Date: Wed, 10 Jun 2026 07:09:42 +0000
Message-ID: <530244.patch.99417e1d3dc5@nixpkgs.nixlore.dev>
In-Reply-To: <530244@nixpkgs.nixlore.dev>
References: <530244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530244/commits/99417e1d3dc51fdb8c15a68659f45abb75f27c88
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rs-lxmf/package.nix | 43 +++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/rs/rs-lxmf/package.nix

diff --git a/pkgs/by-name/rs/rs-lxmf/package.nix b/pkgs/by-name/rs/rs-lxmf/package.nix
new file mode 100644
index 000000000000..5de637e44fb5
--- /dev/null
+++ b/pkgs/by-name/rs/rs-lxmf/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  rs-reticulum,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rs-lxmf";
+  version = "0.9.2";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "ratspeak";
+    repo = "rsLXMF";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-jba/uiQQUO3MdmF2+6AOtdbUXYW43yqplRFUGujN0Oo=";
+  };
+
+  postPatch = ''
+    for crate in rns-crypto rns-wire rns-identity rns-link rns-protocol rns-transport rns-runtime rns-interface; do
+      substituteInPlace Cargo.toml \
+        --replace-fail "../rsReticulum/crates/$crate" "${rs-reticulum.src}/crates/$crate"
+    done
+  '';
+
+  cargoHash = "sha256-ReWw16r9cYIEzilzSsFXYap9ZGhk1mrUVl/bKkQMcVA=";
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Rust implementation of LXMF for Reticulum";
+    homepage = "https://github.com/ratspeak/rsLXMF";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "lxmd-rs";
+  };
+})
