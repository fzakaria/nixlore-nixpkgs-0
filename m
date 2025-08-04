From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hail: init at 0.2.2
Date: Mon, 04 Aug 2025 04:13:51 +0000
Message-ID: <430819.patch.7468c6558584@nixpkgs.nixlore.dev>
In-Reply-To: <430819@nixpkgs.nixlore.dev>
References: <430819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430819/commits/7468c655858432ce08726b33808148403cd343ad
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hail/package.nix | 53 ++++++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/ha/hail/package.nix

diff --git a/pkgs/by-name/ha/hail/package.nix b/pkgs/by-name/ha/hail/package.nix
new file mode 100644
index 000000000000..a85c1a97cce5
--- /dev/null
+++ b/pkgs/by-name/ha/hail/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitea,
+  pkg-config,
+  fontconfig,
+  freetype,
+  libxkbcommon,
+  wayland,
+  SDL2,
+  SDL2_image,
+  SDL2_gfx,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "hail";
+  version = "0.2.2";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "periwinkle";
+    repo = "hail";
+    tag = finalAttrs.version;
+    hash = "sha256-LJodAS24x/dBNyrUxT9F0FHnu4s+Cb+CCtoe7nPM66w=";
+  };
+
+  cargoHash = "sha256-kEPnfRY2McSVNBuBC9VSKK5p8JIUeZh/LeFZQa1Hn5U=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    fontconfig
+    freetype
+    libxkbcommon
+    wayland
+    SDL2
+    SDL2_image
+    SDL2_gfx
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Minimal speedrun timer";
+    homepage = "https://codeberg.org/periwinkle/hail";
+    changelog = "https://codeberg.org/periwinkle/hail/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "hail";
+    platforms = lib.platforms.linux;
+  };
+})
