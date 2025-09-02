From: "kpbaks" <kristoffer.pbs@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glim: init at 0.2.1
Date: Tue, 02 Sep 2025 16:49:09 +0000
Message-ID: <439631.patch.84c0af6b3ea7@nixpkgs.nixlore.dev>
In-Reply-To: <439631@nixpkgs.nixlore.dev>
References: <439631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439631/commits/84c0af6b3ea7f5d68fa8d9d1aae4c5fd4c8f1277
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glim/package.nix | 48 ++++++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/gl/glim/package.nix

diff --git a/pkgs/by-name/gl/glim/package.nix b/pkgs/by-name/gl/glim/package.nix
new file mode 100644
index 000000000000..83ee792d4f8a
--- /dev/null
+++ b/pkgs/by-name/gl/glim/package.nix
@@ -0,0 +1,48 @@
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
+  pname = "glim";
+  version = "0.2.1";
+
+  src = fetchFromGitHub {
+    owner = "junkdog";
+    repo = "glim";
+    tag = "glim-v${finalAttrs.version}";
+    hash = "sha256-m5ZHXEu06kyCGqHBvcBgdgbi6gjHtegWrE1tDnMHyFg=";
+  };
+
+  cargoHash = "sha256-4NJtGqKOUWyv1ZcrQqqZgGI8vzSZpRfcVJWI7TKZCi8=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+  ];
+
+  __darwinAllowLocalNetworking = true;
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "TUI for monitoring GitLab CI/CD pipelines and projects";
+    homepage = "https://github.com/junkdog/glim";
+    changelog = "https://github.com/junkdog/glim/releases/tag/glim-v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kpbaks ];
+    mainProgram = "glim";
+  };
+})
