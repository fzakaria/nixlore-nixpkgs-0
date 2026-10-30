From: "Nauris Steins" <me@naurissteins.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matuwall: init at 0.3.2
Date: Fri, 30 Oct 2026 11:23:56 +0000
Message-ID: <580939.patch.4da66e47f903@nixpkgs.nixlore.dev>
In-Reply-To: <580939@nixpkgs.nixlore.dev>
References: <580939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580939/commits/4da66e47f9036e80ec3f88b9f7badf2e4caf1214
X-GitHub-Login: naurissteins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/matuwall/package.nix | 66 ++++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/ma/matuwall/package.nix

diff --git a/pkgs/by-name/ma/matuwall/package.nix b/pkgs/by-name/ma/matuwall/package.nix
new file mode 100644
index 000000000000..196b5e9fd4e8
--- /dev/null
+++ b/pkgs/by-name/ma/matuwall/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  scdoc,
+  wayland-scanner,
+  versionCheckHook,
+  nix-update-script,
+  wayland,
+  wayland-protocols,
+  libxkbcommon,
+  libpng,
+  libjpeg_turbo,
+  libwebp,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "matuwall";
+  version = "0.3.2";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "naurissteins";
+    repo = "Matuwall";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-oTiojaIBfTxOWDRu4mckEwpvd040Gg4oeFWw20C6kd4=";
+  };
+
+  strictDeps = true;
+  depsBuildBuild = [ pkg-config ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    scdoc
+    wayland-scanner
+  ];
+
+  buildInputs = [
+    wayland
+    wayland-protocols
+    libxkbcommon
+    libpng
+    libjpeg_turbo
+    libwebp
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Fast and lightweight wallpaper picker for Wayland";
+    homepage = "https://github.com/naurissteins/Matuwall";
+    changelog = "https://github.com/naurissteins/Matuwall/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ naurissteins ];
+    platforms = lib.platforms.linux;
+    mainProgram = "matuwall";
+  };
+})
