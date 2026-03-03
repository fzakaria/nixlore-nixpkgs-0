From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lanzaboote-uefi-stub: init at 1.2.0
Date: Tue, 03 Mar 2026 02:26:10 +0000
Message-ID: <496059.patch.8027dc88eaf1@nixpkgs.nixlore.dev>
In-Reply-To: <496059@nixpkgs.nixlore.dev>
References: <496059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496059/commits/8027dc88eaf1580f32469b4fddb54d177e08ef1c
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../la/lanzaboote-uefi-stub/package.nix       | 45 +++++++++++++++++++
 .../tests/is-uefi-executable.nix              | 21 +++++++++
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/la/lanzaboote-uefi-stub/package.nix
 create mode 100644 pkgs/by-name/la/lanzaboote-uefi-stub/tests/is-uefi-executable.nix

diff --git a/pkgs/by-name/la/lanzaboote-uefi-stub/package.nix b/pkgs/by-name/la/lanzaboote-uefi-stub/package.nix
new file mode 100644
index 000000000000..887ea6c8a578
--- /dev/null
+++ b/pkgs/by-name/la/lanzaboote-uefi-stub/package.nix
@@ -0,0 +1,45 @@
+{
+  callPackage,
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "lanzaboote-uefi-stub";
+  version = "1.2.0";
+
+  src = fetchFromGitHub {
+    owner = "nix-community";
+    repo = "lanzaboote";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-sr4Kfp6yaXUeyKL6n0Y8/ElcR3momIRC20HFc+LF22s=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/rust/uefi";
+  cargoHash = "sha256-7s1K80YIuqeEw0jhkXOCOdBKEMN/2v/FWPk3X7SaBDE=";
+
+  passthru = {
+    updateScript = nix-update-script { };
+
+    tests.is-uefi-executable = callPackage ./tests/is-uefi-executable.nix { };
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Lanzaboote UEFI stub for UEFI Secure Boot enablement on NixOS systems";
+    homepage = "https://github.com/nix-community/lanzaboote";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "lanzaboote_stub.efi";
+    maintainers = with lib.maintainers; [
+      raitobezarius
+      ThinkChaos
+    ];
+    platforms = [
+      "x86_64-uefi"
+    ];
+  };
+})
diff --git a/pkgs/by-name/la/lanzaboote-uefi-stub/tests/is-uefi-executable.nix b/pkgs/by-name/la/lanzaboote-uefi-stub/tests/is-uefi-executable.nix
new file mode 100644
index 000000000000..6d88e0fa4a13
--- /dev/null
+++ b/pkgs/by-name/la/lanzaboote-uefi-stub/tests/is-uefi-executable.nix
@@ -0,0 +1,21 @@
+{
+  coreutils,
+  file,
+  lib,
+  lanzaboote-uefi-stub,
+  runCommand,
+}:
+runCommand "is-uefi-executable"
+  {
+    nativeBuildInputs = [
+      coreutils # grep
+      file
+    ];
+  }
+  ''
+    set -euo pipefail
+
+    file ${lib.getExe lanzaboote-uefi-stub} | tee /proc/self/fd/2 | grep -q 'PE32+ executable for EFI (application)'
+
+    touch $out
+  ''
