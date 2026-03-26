From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fyrox-project-manager-unwrapped: init at 1.0.1
Date: Thu, 26 Mar 2026 12:54:58 +0000
Message-ID: <503737.patch.9f55cc6f05e1@nixpkgs.nixlore.dev>
In-Reply-To: <503737@nixpkgs.nixlore.dev>
References: <503737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503737/commits/9f55cc6f05e1a5f6c855156ac4c2532d589290a4
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package.nix                               | 65 +++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/fy/fyrox-project-manager-unwrapped/package.nix

diff --git a/pkgs/by-name/fy/fyrox-project-manager-unwrapped/package.nix b/pkgs/by-name/fy/fyrox-project-manager-unwrapped/package.nix
new file mode 100644
index 000000000000..e9c4182a06eb
--- /dev/null
+++ b/pkgs/by-name/fy/fyrox-project-manager-unwrapped/package.nix
@@ -0,0 +1,65 @@
+{
+  alsa-lib,
+  fetchFromGitHub,
+  fetchpatch2,
+  lib,
+  libGL,
+  libxcb,
+  libxkbcommon,
+  pkg-config,
+  rustPlatform,
+  wayland,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "fyrox-project-manager-unwrapped";
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "FyroxEngine";
+    repo = "Fyrox";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hmqr4R2WpyqtI8hGk4Czqmp3x6TEuUBVD8rMVXBL9ho=";
+  };
+
+  cargoPatches = [
+    (fetchpatch2 {
+      name = "add-cargo-lock.patch";
+      url = "https://github.com/EpicEric/Fyrox/commit/6bc6081f0fb45f56d02a24a8d6ed43a7d565f570.patch?full_index=1";
+      hash = "sha256-q95sEEYKM/SE9yjbjbCX6cL4Bbosgz1kaIQa2gmVmD8=";
+    })
+  ];
+  cargoHash = "sha256-B5MrrhXTfT+tyT93FTE3VM5Vk3bwqnLmJYlFtFE61Lw=";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    alsa-lib
+    libGL
+    libxcb
+    libxkbcommon
+    wayland
+  ];
+
+  buildAndTestSubdir = "project-manager";
+
+  postInstall = ''
+    install -Dm444 pics/logo.png $out/share/icons/hicolor/128x128/apps/fyrox.png
+  '';
+
+  passthru = {
+    inherit (finalAttrs) buildInputs;
+  };
+
+  meta = {
+    description = "3D and 2D game engine written in Rust";
+    homepage = "https://fyrox.rs/";
+    changelog = "https://github.com/FyroxEngine/Fyrox/blob/master/CHANGELOG.md";
+    license = lib.licenses.mit;
+    mainProgram = "fyrox-project-manager";
+    maintainers = with lib.maintainers; [ EpicEric ];
+    platforms = lib.platforms.linux;
+  };
+})
