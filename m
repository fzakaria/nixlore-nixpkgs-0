From: "Tyce Herrman" <Tyce.Herrman@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] oxvg: init at 0.0.5
Date: Thu, 02 Jul 2026 14:34:31 +0000
Message-ID: <537827.patch.00f9c93035a8@nixpkgs.nixlore.dev>
In-Reply-To: <537827@nixpkgs.nixlore.dev>
References: <537827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537827/commits/00f9c93035a8929680df336d0dd128396644d483
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 pkgs/by-name/ox/oxvg/package.nix | 33 ++++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/ox/oxvg/package.nix

diff --git a/pkgs/by-name/ox/oxvg/package.nix b/pkgs/by-name/ox/oxvg/package.nix
new file mode 100644
index 000000000000..b3b9a54df0cc
--- /dev/null
+++ b/pkgs/by-name/ox/oxvg/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  fetchCrate,
+  nix-update-script,
+  rustPlatform,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "oxvg";
+  version = "0.0.5";
+  __structuredAttrs = true;
+
+  src = fetchCrate {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-I52L0cbj7BYdHVVhJEdhT28DRTg/f7eWpN0qGxfSdhQ=";
+  };
+
+  cargoHash = "sha256-+dfM2/SjUTwNAoKC7cjw2Ba1RNp6BwmbR1TxXtp9W4E=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Vector image toolchain";
+    homepage = "https://github.com/noahbald/oxvg";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ tyceherrman ];
+    mainProgram = "oxvg";
+  };
+})
