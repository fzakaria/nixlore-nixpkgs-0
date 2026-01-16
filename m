From: "kpbaks" <kristoffer.pbs@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ekphos: init at 0.20.10
Date: Fri, 16 Jan 2026 11:32:29 +0000
Message-ID: <480670.patch.e5465fad58e1@nixpkgs.nixlore.dev>
In-Reply-To: <480670@nixpkgs.nixlore.dev>
References: <480670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480670/commits/e5465fad58e1c8099eb02e42f219c193dff46dd5
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ek/ekphos/package.nix | 38 ++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/ek/ekphos/package.nix

diff --git a/pkgs/by-name/ek/ekphos/package.nix b/pkgs/by-name/ek/ekphos/package.nix
new file mode 100644
index 000000000000..cd12a627c840
--- /dev/null
+++ b/pkgs/by-name/ek/ekphos/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "ekphos";
+  version = "0.20.10";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "hanebox";
+    repo = "ekphos";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-mZ6yQdPpJ9PglYyHwivVDO05vRPvwZG7DPEBJeOVlFE=";
+  };
+
+  cargoHash = "sha256-s6Elg0Fqxdlc2/428oV7POMqphx8vWaLOncO5kZyBfQ=";
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Lightweight, fast, terminal-based markdown research tool inspired by Obsidian";
+    homepage = "https://ekphos.netlify.app/docs";
+    downloadPage = "https://github.com/hanebox/ekphos";
+    changelog = "https://github.com/hanebox/ekphos/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kpbaks ];
+    mainProgram = "ekphos";
+  };
+})
