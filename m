From: =?utf-8?q?Th=C3=A9o_Bori?= <theobori@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gophie: init at 2.3.3
Date: Fri, 19 Dec 2025 10:42:44 +0000
Message-ID: <472348.patch.6260c76dd6c0@nixpkgs.nixlore.dev>
In-Reply-To: <472348@nixpkgs.nixlore.dev>
References: <472348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472348/commits/6260c76dd6c0965839bf698da40fcdd31b4c65f8
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gophie/package.nix | 96 ++++++++++++++++++++++++++++++
 1 file changed, 96 insertions(+)
 create mode 100644 pkgs/by-name/go/gophie/package.nix

diff --git a/pkgs/by-name/go/gophie/package.nix b/pkgs/by-name/go/gophie/package.nix
new file mode 100644
index 000000000000..988183c82ad0
--- /dev/null
+++ b/pkgs/by-name/go/gophie/package.nix
@@ -0,0 +1,96 @@
+{
+  lib,
+  makeDesktopItem,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  nix-update-script,
+  stdenv,
+  makeWrapper,
+  libGL,
+  libxkbcommon,
+  wayland,
+  vulkan-loader,
+  libx11,
+  libxcb,
+  libxcursor,
+  libxi,
+  libxrandr,
+  xdg-utils,
+  copyDesktopItems,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "gophie";
+  version = "2.3.3";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "jankammerath";
+    repo = "gophie";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-h5L57lYWPIbY/Kwk//JBqZunMvU2ZsTopQhDB7Fytx0=";
+  };
+
+  cargoHash = "sha256-bGHXGjFWiGOYV/9VyTEv4bYgukW7VRIuKEZTTR6+PqY=";
+
+  nativeBuildInputs = [
+    pkg-config
+    copyDesktopItems
+    makeWrapper
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "gophie";
+      exec = "gophie %u";
+      icon = "gophie";
+      comment = finalAttrs.meta.description;
+      desktopName = "Gophie";
+      categories = [
+        "Network"
+        "WebBrowser"
+      ];
+      terminal = false;
+      genericName = "Gopher Browser";
+      mimeTypes = [ "x-scheme-handler/gopher" ];
+    })
+  ];
+
+  postInstall = ''
+    install -Dm444 res/icon.png $out/share/icons/hicolor/256x256/apps/gophie.png
+    wrapProgram $out/bin/gophie \
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    --prefix LD_LIBRARY_PATH : ${
+      lib.makeLibraryPath [
+        libGL
+        libxkbcommon
+        wayland
+        vulkan-loader
+        libx11
+        libxcb
+        libxcursor
+        libxi
+        libxrandr
+      ]
+    } \
+  ''
+  + ''
+    --prefix PATH : ${lib.makeBinPath [ xdg-utils ]}
+  '';
+
+  doCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Cross-platform client for the Gopher protocol";
+    homepage = "https://github.com/jankammerath/gophie";
+    changelog = "https://github.com/jankammerath/gophie/releases/tag/v${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ theobori ];
+    mainProgram = "gophie";
+  };
+})
