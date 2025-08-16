From: "chillcicada" <2210227279@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] projclean: init at 0.8.0
Date: Sat, 16 Aug 2025 07:28:19 +0000
Message-ID: <434163.patch.02b7b8270fed@nixpkgs.nixlore.dev>
In-Reply-To: <434163@nixpkgs.nixlore.dev>
References: <434163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434163/commits/02b7b8270fede6e914f9aac6a1e7bc5586c5b69b
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/projclean/package.nix | 37 +++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/pr/projclean/package.nix

diff --git a/pkgs/by-name/pr/projclean/package.nix b/pkgs/by-name/pr/projclean/package.nix
new file mode 100644
index 000000000000..221b34554dae
--- /dev/null
+++ b/pkgs/by-name/pr/projclean/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "projclean";
+  version = "0.8.0";
+
+  src = fetchFromGitHub {
+    owner = "sigoden";
+    repo = "projclean";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-EScezOsfiirg8YbhteFxuVTodeup8tUzZdcrWveJxWE=";
+  };
+
+  cargoHash = "sha256-9atTgWg1iYCeXsRLLMOR87CbpIezD3ozMMOgumRNKAg=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Project dependencies & build artifacts cleanup tool";
+    homepage = "https://github.com/sigoden/projclean";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ chillcicada ];
+    mainProgram = "projclean";
+  };
+})
