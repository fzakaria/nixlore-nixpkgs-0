From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tilinggallery: init at 0.3.0
Date: Fri, 08 Aug 2025 09:48:08 +0000
Message-ID: <431968.patch.da72675b7cef@nixpkgs.nixlore.dev>
In-Reply-To: <431968@nixpkgs.nixlore.dev>
References: <431968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431968/commits/da72675b7cef25c3aa8fcc19d5511c170029bde8
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tilinggallery/package.nix | 48 +++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/ti/tilinggallery/package.nix

diff --git a/pkgs/by-name/ti/tilinggallery/package.nix b/pkgs/by-name/ti/tilinggallery/package.nix
new file mode 100644
index 000000000000..9ba4ffa3bfbd
--- /dev/null
+++ b/pkgs/by-name/ti/tilinggallery/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  fontconfig,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "tiling-gallery";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "roothch";
+    repo = "TilingGallery";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-k6AHNvizXitrdY/K13B/eVBCvdmfVou7Zv3tslHA4T8=";
+  };
+
+  cargoHash = "sha256-xr+gVDaxGtu7U/HaJoFXzNztvp+LNYAGuMqKA9QyXHg=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ fontconfig ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CLI tool for generating aperiodic tilings";
+    longDescription = ''
+      Tiling Gallery is a Rust-based CLI tool for generating SVG
+      images of two types of aperiodic tilings:
+
+      - Penrose tiling using the De Bruijn pentagrid method Pinwheel
+
+      - tiling with recursive triangle subdivision
+
+      This project is ideal for generating mathematical and artistic
+      patterns based on non-periodic tilings.
+    '';
+    homepage = "https://github.com/roothch/TilingGallery";
+    changelog = "https://github.com/roothch/TilingGallery/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "tiling-gallery";
+  };
+})
