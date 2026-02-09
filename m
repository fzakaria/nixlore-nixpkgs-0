From: "Luke" <luke@maraud.earth>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] iroh-ssh: init at 0.2.8
Date: Mon, 09 Feb 2026 00:13:36 +0000
Message-ID: <488529.patch.18344eb7fd68@nixpkgs.nixlore.dev>
In-Reply-To: <488529@nixpkgs.nixlore.dev>
References: <488529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488529/commits/18344eb7fd6887cb21ff6079d44ddcfd34e0ec6b
X-GitHub-Login: LukeDSchenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ir/iroh-ssh/package.nix | 52 ++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/ir/iroh-ssh/package.nix

diff --git a/pkgs/by-name/ir/iroh-ssh/package.nix b/pkgs/by-name/ir/iroh-ssh/package.nix
new file mode 100644
index 000000000000..7d904499ff74
--- /dev/null
+++ b/pkgs/by-name/ir/iroh-ssh/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  autoAddDriverRunpath,
+  installShellFiles,
+  writableTmpDirAsHomeHook,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "iroh-ssh";
+  version = "0.2.8";
+
+  src = fetchFromGitHub {
+    owner = "rustonbsd";
+    repo = "iroh-ssh";
+    tag = finalAttrs.version;
+    hash = "sha256-jKJ0dathwsFif2N/X4CnMAG74h0h/5hnuWWwbJrbU18=";
+  };
+
+  cargoHash = "sha256-KZu4HA5E9R4sdBW5cdhyA5E2bo2YN2TPSKDlJuzDGnU=";
+
+  nativeBuildInputs = [
+    autoAddDriverRunpath
+    installShellFiles
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
+  versionCheckProgram = "${placeholder "out"}/bin/iroh-ssh";
+  versionCheckProgramArg = "version";
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "ssh without ip";
+    homepage = "https://github.com/rustonbsd/iroh-ssh";
+    maintainers = "LukeDSchenk";
+    license = lib.licenses.mit;
+    mainProgram = "iroh-ssh";
+  };
+})
+
+
