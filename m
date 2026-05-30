From: "holly" <oliviafloof@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cheese-paper: init at 1.0.0-unstable-2026-08-16
Date: Sat, 30 May 2026 19:36:50 +0000
Message-ID: <526096.patch.661ea6e94893@nixpkgs.nixlore.dev>
In-Reply-To: <526096@nixpkgs.nixlore.dev>
References: <526096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526096/commits/661ea6e9489305523958f8744f6c503856f833ba
X-GitHub-Login: aquifolly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/cheese-paper/package.nix | 73 ++++++++++++++++++++++++
 1 file changed, 73 insertions(+)
 create mode 100644 pkgs/by-name/ch/cheese-paper/package.nix

diff --git a/pkgs/by-name/ch/cheese-paper/package.nix b/pkgs/by-name/ch/cheese-paper/package.nix
new file mode 100644
index 000000000000..2bb5355cf6e9
--- /dev/null
+++ b/pkgs/by-name/ch/cheese-paper/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  rustPlatform,
+  pkg-config,
+  libgit2,
+  libxkbcommon,
+  openssl,
+  vulkan-loader,
+  zlib,
+  stdenv,
+  wayland,
+  nix-update-script,
+  fetchFromCodeberg,
+  dbus,
+  makeWrapper,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "cheese-paper";
+  version = "1.0.0-unstable-2026-08-16";
+
+  __structuredAttrs = true;
+
+  src = fetchFromCodeberg {
+    owner = "ByteOfBrie";
+    repo = "cheese-paper";
+    rev = "17ee1ee33077321bb0b04c2c9ede55f5a2acdb4d";
+    hash = "sha256-UiOpavy0N486NQ8yINKYRKWalZnPtBWPZgwFZThG2CY=";
+    fetchLFS = true;
+  };
+  cargoHash = "sha256-LZCX40dq+NlD6EEaKD1JtKloUqudjO9IssAXOpmSWD8=";
+
+  nativeBuildInputs = [
+    pkg-config
+    makeWrapper
+  ];
+
+  buildInputs = [
+    libgit2
+    libxkbcommon
+    openssl
+    vulkan-loader
+    zlib
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    wayland
+  ];
+
+  # disable update checking
+  buildNoDefaultFeatures = true;
+
+  postFixup = ''
+    wrapProgram $out/bin/cheese-paper \
+      --prefix LD_LIBRARY_PATH : ${
+        lib.makeLibraryPath [
+          wayland
+          vulkan-loader
+          libxkbcommon
+          dbus
+        ]
+      }
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Organized writing tool with simple file format";
+    homepage = "https://codeberg.org/ByteOfBrie/cheese-paper";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ aquifolly ];
+    mainProgram = "cheese-paper";
+  };
+})
