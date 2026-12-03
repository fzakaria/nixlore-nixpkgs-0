From: "Nils van Lueck" <nils@vanlueck.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] waylandshot: init at 0.1.3
Date: Thu, 03 Dec 2026 07:46:25 +0000
Message-ID: <596942.patch.fd42edad8eeb@nixpkgs.nixlore.dev>
In-Reply-To: <596942@nixpkgs.nixlore.dev>
References: <596942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596942/commits/fd42edad8eeb867b51427bf2ca4208aea82b8194
X-GitHub-Login: vanlueckn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/wa/waylandshot/package.nix | 106 ++++++++++++++++++++++++
 1 file changed, 106 insertions(+)
 create mode 100644 pkgs/by-name/wa/waylandshot/package.nix

diff --git a/pkgs/by-name/wa/waylandshot/package.nix b/pkgs/by-name/wa/waylandshot/package.nix
new file mode 100644
index 000000000000..12cce447aa93
--- /dev/null
+++ b/pkgs/by-name/wa/waylandshot/package.nix
@@ -0,0 +1,106 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  wrapGAppsHook4,
+  aws-lc,
+  cacert,
+  cairo,
+  gdk-pixbuf,
+  glib,
+  graphene,
+  gtk4,
+  gtk4-layer-shell,
+  libadwaita,
+  libssh2,
+  openssl,
+  pango,
+  zlib,
+  # Runtime programs WaylandShot calls; they are appended to PATH, so versions the user
+  # installed take precedence.
+  ffmpeg-headless,
+  grim,
+  wf-recorder,
+  wl-clipboard,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "waylandshot";
+  version = "0.1.3";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "vanlueckn";
+    repo = "WaylandShot";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-YdxyRhggL12TVekhzpiZ5AdVtNQgOIUjXh63lmJgIP4=";
+  };
+
+  cargoHash = "sha256-qN5a6yisDnH9Vd7h3B0dCpqOmWfkAw6d2G/V4w140+4=";
+
+  # The repository links with clang + mold (.cargo/config.toml); use the default toolchain.
+  postPatch = ''
+    sed -i -e '/^linker = "clang"$/d' -e '/fuse-ld=mold/d' .cargo/config.toml
+  '';
+
+  nativeBuildInputs = [
+    pkg-config
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    # nixpkgs sets AWS_LC_SYS_USE_SYSTEM; aws-lc-sys (rustls crypto) links this one.
+    aws-lc
+    cairo
+    gdk-pixbuf
+    glib
+    graphene
+    gtk4
+    gtk4-layer-shell
+    libadwaita
+    libssh2
+    openssl
+    pango
+    zlib
+  ];
+
+  # The HTTP client tests need CA certificates, which the build sandbox does not have.
+  nativeCheckInputs = [ cacert ];
+
+  preCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+
+  postInstall = ''
+    id=io.github.vanlueckn.WaylandShot
+    install -Dm644 data/$id.desktop -t $out/share/applications
+    install -Dm644 data/$id.svg -t $out/share/icons/hicolor/scalable/apps
+    install -Dm644 data/$id.metainfo.xml -t $out/share/metainfo
+    install -Dm644 data/$id.xml -t $out/share/mime/packages
+  '';
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --suffix PATH : ${
+        lib.makeBinPath [
+          ffmpeg-headless
+          grim
+          wf-recorder
+          wl-clipboard
+        ]
+      }
+    )
+  '';
+
+  meta = {
+    description = "ShareX-style screenshot, screen recording and upload tool for Wayland";
+    homepage = "https://github.com/vanlueckn/WaylandShot";
+    changelog = "https://github.com/vanlueckn/WaylandShot/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    mainProgram = "waylandshot";
+    maintainers = with lib.maintainers; [ vanlueckn ];
+    platforms = lib.platforms.linux;
+  };
+})
