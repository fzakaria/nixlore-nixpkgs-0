From: "Ethan Thoma" <ethanthoma@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] popcorn-cli: init at 1.3.30
Date: Tue, 04 Nov 2025 19:48:53 +0000
Message-ID: <458569.patch.0304c5f4223c@nixpkgs.nixlore.dev>
In-Reply-To: <458569@nixpkgs.nixlore.dev>
References: <458569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458569/commits/0304c5f4223c45055d31fb05d3fc1a43affd08aa
X-GitHub-Login: ethanthoma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/popcorn-cli/package.nix | 39 +++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/po/popcorn-cli/package.nix

diff --git a/pkgs/by-name/po/popcorn-cli/package.nix b/pkgs/by-name/po/popcorn-cli/package.nix
new file mode 100644
index 000000000000..ae54612bb51a
--- /dev/null
+++ b/pkgs/by-name/po/popcorn-cli/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "popcorn-cli";
+  version = "1.3.30";
+
+  src = fetchFromGitHub {
+    owner = "gpu-mode";
+    repo = "popcorn-cli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-8bP9oQiAoCqtUsqaMVUa6Y59wNw0hCszczbRSLraLg0=";
+  };
+
+  cargoHash = "sha256-hVmsLNBZLXP6fqc30Q6ZAVYlLTIJKWujNStuEPFDeYk=";
+
+  env.CLI_VERSION = finalAttrs.version;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CLI for submitting solutions to the Popcorn Discord Bot";
+    homepage = "https://github.com/gpu-mode/popcorn-cli";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ethanthoma ];
+    mainProgram = "popcorn-cli";
+  };
+})
