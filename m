From: "nartsisss" <nartsiss@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] packsquash: init at 0.4.1
Date: Sun, 26 Jul 2026 19:47:09 +0000
Message-ID: <546046.patch.0a4d5d7dff1b@nixpkgs.nixlore.dev>
In-Reply-To: <546046@nixpkgs.nixlore.dev>
References: <546046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546046/commits/0a4d5d7dff1b92eb836f67d5a64ac7cd2644b000
X-GitHub-Login: nartsisss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/packsquash/package.nix | 51 ++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/pa/packsquash/package.nix

diff --git a/pkgs/by-name/pa/packsquash/package.nix b/pkgs/by-name/pa/packsquash/package.nix
new file mode 100644
index 000000000000..9915b296aab4
--- /dev/null
+++ b/pkgs/by-name/pa/packsquash/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  cmake,
+  versionCheckHook,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "packsquash";
+  version = "0.4.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    repo = "PackSquash";
+    owner = "ComunidadAylas";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-c2nVG9qjla3E5O5oD57+KxYh21Iu+fL1LFNC+rw6QR0=";
+  };
+
+  cargoHash = "sha256-dx2Cm2zNr9FARd1fc6ehynxrA1qHwtQQGMmEbGuc0dk=";
+
+  env = {
+    # Requires nightly toolchain for feature(core_intrinsics)
+    RUSTC_BOOTSTRAP = 1;
+    # if_let_guard is stable since Rust 1.95.0, but some deps still carry
+    # the stale #![feature(if_let_guard)] attribute.
+    RUSTFLAGS = "-A stable-features";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  # Fails in sandbox
+  checkFlags = [
+    "--skip=squash_zip::system_id::tests"
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Resource and data pack optimizer for Minecraft: Java Edition";
+    homepage = "https://packsquash.aylas.org/";
+    changelog = "https://github.com/ComunidadAylas/PackSquash/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ nartsiss ];
+    mainProgram = "packsquash";
+  };
+})
