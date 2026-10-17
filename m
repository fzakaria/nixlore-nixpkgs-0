From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liblhdcv5: init at 0.1.1
Date: Sat, 17 Oct 2026 03:33:44 +0000
Message-ID: <575109.patch.c8c01f5403e1@nixpkgs.nixlore.dev>
In-Reply-To: <575109@nixpkgs.nixlore.dev>
References: <575109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575109/commits/c8c01f5403e18d09944732e08452f845da50a970
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liblhdcv5/package.nix | 50 +++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/li/liblhdcv5/package.nix

diff --git a/pkgs/by-name/li/liblhdcv5/package.nix b/pkgs/by-name/li/liblhdcv5/package.nix
new file mode 100644
index 000000000000..92aa12d2e9b5
--- /dev/null
+++ b/pkgs/by-name/li/liblhdcv5/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  cargo,
+  rustc,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "liblhdcv5";
+  version = "0.1.1";
+
+  src = fetchFromGitHub {
+    owner = "DBeidachazi";
+    repo = "liblhdcv5";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/QxxscRrm6aFB8PZPtwkrXzoQn51lJXcp7fA4UCtjso=";
+  };
+
+  cargoRoot = "aosp";
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) src cargoRoot;
+    hash = "sha256-vnNZ6gTW5zWEPpegBEu/8Jt1edZKJ/PhPT0XI664Ub8=";
+  };
+
+  nativeBuildInputs = [
+    cargo
+    rustc
+    rustPlatform.cargoSetupHook
+  ];
+
+  makeFlags = [ "PREFIX=${placeholder "out"}" ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  enableParallelBuilding = true;
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--use-github-releases" ]; };
+
+  meta = {
+    description = "AOSP LHDC v5 Bluetooth encoder library for Linux";
+    homepage = "https://github.com/DBeidachazi/liblhdcv5";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ ccicnce113424 ];
+    platforms = lib.platforms.linux;
+  };
+})
