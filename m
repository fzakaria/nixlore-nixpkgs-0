From: "Max Allfrey" <max.allfrey@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] psst-auth: init at 0.2.0
Date: Wed, 02 Sep 2026 02:29:11 +0000
Message-ID: <558975.patch.40f4dc0194a4@nixpkgs.nixlore.dev>
In-Reply-To: <558975@nixpkgs.nixlore.dev>
References: <558975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558975/commits/40f4dc0194a4287e2a6a87e4f466540a47f67c13
X-GitHub-Login: araucaria223
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/psst-auth/package.nix | 65 +++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/ps/psst-auth/package.nix

diff --git a/pkgs/by-name/ps/psst-auth/package.nix b/pkgs/by-name/ps/psst-auth/package.nix
new file mode 100644
index 000000000000..1264b8d8b43f
--- /dev/null
+++ b/pkgs/by-name/ps/psst-auth/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  patchelf,
+  fontconfig,
+  freetype,
+  libxkbcommon,
+  vulkan-loader,
+  systemdLibs,
+  stdenv,
+  wayland,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "psst-auth";
+  version = "0.2.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "phisch";
+    repo = "psst";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-yZ0oHKQ4VEZRXxNCVFIumKMT/wIfGt+o/gwubk8u4sU=";
+  };
+
+  cargoHash = "sha256-H1mmA9x8iXib18+7JJt+AB1SEogbkmGA7HzX0AytXOE=";
+
+  nativeBuildInputs = [
+    pkg-config
+    rustPlatform.bindgenHook
+    patchelf
+  ];
+
+  buildInputs = [
+    fontconfig
+    freetype
+    libxkbcommon
+    vulkan-loader
+    systemdLibs
+    wayland
+  ];
+
+  postFixup = ''
+    libPath="${lib.makeLibraryPath finalAttrs.buildInputs}"
+    for bin in $out/bin/*; do
+      patchelf --set-rpath "$libPath" "$bin"
+    done
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Beautiful (and themeable), unified UI for your pinentry, GNOME keyring-prompter and polkit-agent";
+    homepage = "https://github.com/phisch/psst";
+    changelog = "https://github.com/phisch/psst/releases/tag/${finalAttrs.src.tag}";
+    license = with lib.licenses; [
+      gpl3Only
+      mpl20
+    ];
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ araucaria223 ];
+  };
+})
