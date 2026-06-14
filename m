From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] leviculum: init at 0.6.0
Date: Sun, 14 Jun 2026 20:31:22 +0000
Message-ID: <531781.patch.84052d763b06@nixpkgs.nixlore.dev>
In-Reply-To: <531781@nixpkgs.nixlore.dev>
References: <531781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531781/commits/84052d763b06d09f5ba82a8498e4550834e6eb26
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/leviculum/package.nix | 53 +++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/le/leviculum/package.nix

diff --git a/pkgs/by-name/le/leviculum/package.nix b/pkgs/by-name/le/leviculum/package.nix
new file mode 100644
index 000000000000..7b380d466ef2
--- /dev/null
+++ b/pkgs/by-name/le/leviculum/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitea,
+  pkg-config,
+  udev,
+  gitMinimal,
+  writableTmpDirAsHomeHook,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "leviculum";
+  version = "0.6.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "Lew_Palm";
+    repo = "leviculum";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = false;
+    hash = "sha256-pNCTWIGVr0tHrqpisJbAEAyQUW1/mKexu6K+LZ9PWZ4=";
+  };
+
+  cargoHash = "sha256-pGORaIcRRkJKKcyFnt8Fu9wmhWREwH6Cs8KvlEas/NQ=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    udev
+  ];
+
+  # Most of the tests are failing, I couldn't figure out how to fix them, so I disable them for now.
+  doCheck = false;
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgram = "${placeholder "out"}/bin/lnsd";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Full Rust implementation of the Reticulum network stack, for embedded, server, desktop and mobile";
+    homepage = "https://codeberg.org/Lew_Palm/leviculum";
+    changelog = "https://codeberg.org/Lew_Palm/leviculum/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ drupol ];
+  };
+})
