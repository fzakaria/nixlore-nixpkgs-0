From: "bgl gwyng" <bgl@gwyng.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aqueous: init at 0.0.20261031
Date: Sun, 01 Nov 2026 02:20:22 +0000
Message-ID: <581621.patch.8be181fc89e9@nixpkgs.nixlore.dev>
In-Reply-To: <581621@nixpkgs.nixlore.dev>
References: <581621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581621/commits/8be181fc89e947661760659562ded60d93ae1b1c
X-GitHub-Login: bglgwyng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/aq/aqueous/package.nix | 58 +++++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/aq/aqueous/package.nix

diff --git a/pkgs/by-name/aq/aqueous/package.nix b/pkgs/by-name/aq/aqueous/package.nix
new file mode 100644
index 000000000000..cd8afacf8fc7
--- /dev/null
+++ b/pkgs/by-name/aq/aqueous/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  zstd,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "aqueous";
+  version = "0.0.20261031";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "lifthrasiir";
+    repo = "aqueous";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-WfxVn7Gx4Unr8fACTZysiYexVM1IDgas+5avVloxPHs=";
+    fetchSubmodules = true;
+  };
+
+  cargoHash = "sha256-mmPaTbhkbdPDKUQPUIqR6Bh/T+12y1s37ctmQSWGz5s=";
+
+  cargoBuildFlags = [
+    "--package"
+    "aqr"
+  ];
+  cargoTestFlags = finalAttrs.cargoBuildFlags;
+
+  checkFlags = [
+    # restores a setuid bit, which the sandbox does not allow
+    "--skip=metadata_kept"
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    zstd
+  ];
+
+  env = {
+    ZSTD_SYS_USE_PKG_CONFIG = true;
+  };
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Aqueous Archive Format";
+    homepage = "https://github.com/lifthrasiir/aqueous";
+    changelog = "https://github.com/lifthrasiir/aqueous/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit0;
+    maintainers = with lib.maintainers; [ bglgwyng ];
+    mainProgram = "aqr";
+  };
+})
