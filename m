From: "eveeifyeve" <88671402+Eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] verve: init at 0.3.2
Date: Wed, 03 Sep 2025 03:27:06 +0000
Message-ID: <439762.patch.79756671ee96@nixpkgs.nixlore.dev>
In-Reply-To: <439762@nixpkgs.nixlore.dev>
References: <439762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439762/commits/79756671ee96620ce5eb666582f554bbaddc11d8
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update package.nix

Co-authored-by: Acid Bong <acidbong@tilde.club>

Update package.nix

Co-authored-by: Acid Bong <acidbong@tilde.club>

Update package.nix

Co-authored-by: Acid Bong <acidbong@tilde.club>
---
 pkgs/by-name/ve/verve/package.nix | 52 +++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/ve/verve/package.nix

diff --git a/pkgs/by-name/ve/verve/package.nix b/pkgs/by-name/ve/verve/package.nix
new file mode 100644
index 000000000000..477c88a29cbc
--- /dev/null
+++ b/pkgs/by-name/ve/verve/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  rustPlatform,
+  fetchYarnDeps,
+  yarnConfigHook,
+  yarnBuildHook,
+  cargo-tauri_1,
+  fetchFromGitHub,
+  nix-update-script,
+  nodejs,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "verve";
+  version = "0.3.2";
+
+  src = fetchFromGitHub {
+    owner = "parthjadhav";
+    repo = "verve";
+    tag = finalAttrs.version;
+    hash = "sha256-u5rGIBpq+DWE+XcPmvfZUfJ/V0sSUm8bHjMLfVhRRiA=";
+  };
+
+  cargoHash = "sha256-Yxt6oSG91y8GOInsP98FXGssop63vo0SIxisdq76Uzo=";
+
+  yarnOfflineCache = fetchYarnDeps {
+    yarnLock = finalAttrs.src + "/yarn.lock";
+    hash = "sha256-bFTIsQGlYN53/Wnqh5yuFIqAe1XXvNp+Q4BxgoZUvpg=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    cargo-tauri_1.hook
+    yarnConfigHook
+    yarnBuildHook
+  ];
+
+  cargoRoot = "src-tauri";
+  buildAndTestSubdir = finalAttrs.cargoRoot;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Modern Open-Source Launcher alternative to Raycast";
+    homepage = "https://github.com/ParthJadhav/Verve";
+    changelog = "https://github.com/ParthJadhav/Verve/releases/tag/${finalAttrs.version}";
+
+    license = lib.licenses.agpl3Only;
+    mainProgram = "verve";
+    platforms = lib.platforms.darwin;
+    maintainers = with lib.maintainers; [ eveeifyeve ];
+  };
+})
