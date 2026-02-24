From: "Chad Norvell" <chadnorvell@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] chezmoi-modify-manager: init at 3.7.0
Date: Tue, 24 Feb 2026 02:51:05 +0000
Message-ID: <493535.patch.fec255814f57@nixpkgs.nixlore.dev>
In-Reply-To: <493535@nixpkgs.nixlore.dev>
References: <493535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493535/commits/fec255814f57d368d302b2436dcf108038aff250
X-GitHub-Login: chadnorvell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ch/chezmoi-modify-manager/package.nix     | 42 +++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/ch/chezmoi-modify-manager/package.nix

diff --git a/pkgs/by-name/ch/chezmoi-modify-manager/package.nix b/pkgs/by-name/ch/chezmoi-modify-manager/package.nix
new file mode 100644
index 000000000000..03e276e5cdc1
--- /dev/null
+++ b/pkgs/by-name/ch/chezmoi-modify-manager/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  dbus,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "chezmoi-modify-manager";
+  version = "3.7.0";
+
+  src = fetchFromGitHub {
+    owner = "VorpalBlade";
+    repo = "chezmoi_modify_manager";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-S/KyyCHYytm/v6Bmld+JxcfmCrLaSgLBhJrz6nQlpVo=";
+  };
+
+  cargoHash = "sha256-MT/RxJS46mQBR84gwXl6SdKF3PgZ5CmyYWiX+dROBg8=";
+
+  nativeBuildInputs = [ pkg-config ] ++ lib.optionals stdenv.cc.isClang [ rustPlatform.bindgenHook ];
+
+  buildInputs = [ dbus ];
+
+  buildNoDefaultFeatures = true;
+  buildFeatures = [ "keyring" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Chezmoi addon to patch ini files with mixed settings and state";
+    homepage = "https://github.com/VorpalBlade/chezmoi_modify_manager";
+    changelog = "https://github.com/VorpalBlade/chezmoi_modify_manager/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ chadnorvell ];
+    mainProgram = "chezmoi_modify_manager";
+    platforms = lib.platforms.linux;
+  };
+})
