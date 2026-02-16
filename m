From: "kpbaks" <kristoffer.pbs@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mdvi: init at 0.6.6
Date: Mon, 16 Feb 2026 20:16:59 +0000
Message-ID: <491137.patch.18f2f9e4ff48@nixpkgs.nixlore.dev>
In-Reply-To: <491137@nixpkgs.nixlore.dev>
References: <491137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491137/commits/18f2f9e4ff4848b8905db9822f62702861cb6d0f
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdvi/package.nix | 35 ++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/md/mdvi/package.nix

diff --git a/pkgs/by-name/md/mdvi/package.nix b/pkgs/by-name/md/mdvi/package.nix
new file mode 100644
index 000000000000..7745aeea56b0
--- /dev/null
+++ b/pkgs/by-name/md/mdvi/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "mdvi";
+  version = "0.6.6";
+
+  src = fetchFromGitHub {
+    owner = "taf2";
+    repo = "mdvi";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-//nu1DzswDw14gzs/hRGAnMgsHEuARX9p/BwjQTWtyM=";
+  };
+
+  cargoHash = "sha256-AtM0AMP/ICqNamKfdI/MaHMK8uFfjlHIKAZYASA2yHk=";
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Terminal markdown viewer with Vim-style navigation";
+    homepage = "https://github.com/taf2/mdvi";
+    changelog = "https://github.com/taf2/mdvi/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kpbaks ];
+    mainProgram = "mdvi";
+  };
+})
