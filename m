From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] simit: init at 0.8.0
Date: Fri, 22 May 2026 08:56:35 +0000
Message-ID: <522962.patch.0722f0957795@nixpkgs.nixlore.dev>
In-Reply-To: <522962@nixpkgs.nixlore.dev>
References: <522962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522962/commits/0722f0957795123eb4d5a9163bccfac0b0435ff9
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simit/package.nix | 41 +++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/si/simit/package.nix

diff --git a/pkgs/by-name/si/simit/package.nix b/pkgs/by-name/si/simit/package.nix
new file mode 100644
index 000000000000..1dc4510abf6f
--- /dev/null
+++ b/pkgs/by-name/si/simit/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  fetchCrate,
+  clippy,
+  nix-update-script,
+  rustPlatform,
+  versionCheckHook,
+  git,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "simit";
+  version = "0.8.0";
+
+  src = fetchCrate {
+    pname = "simit";
+    inherit (finalAttrs) version;
+    hash = "sha256-NJou2R+K41JxMqXIbYwiHeoLuhflbN99ksVZgZTkb9I=";
+  };
+
+  cargoHash = "sha256-1BqrVbaa/Calo2T8ktIyYcmS765khQdqkabe7gv9cKw=";
+
+  nativeCheckInputs = [
+    clippy
+    git
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Semver-aware git commit helper for Rust projects";
+    homepage = "https://codeberg.org/caniko/simit";
+    changelog = "https://codeberg.org/caniko/simit/src/tag/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ caniko ];
+    mainProgram = "simit";
+  };
+})
