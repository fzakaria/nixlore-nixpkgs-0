From: "idkdontaskm3" <idkdontaskm3@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] impactor: init at 2.6.0
Date: Fri, 31 Jul 2026 00:29:09 +0000
Message-ID: <547597.patch.9738548d822f@nixpkgs.nixlore.dev>
In-Reply-To: <547597@nixpkgs.nixlore.dev>
References: <547597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547597/commits/9738548d822fa1da60e713221cee46d046a3d1f5
X-GitHub-Login: idkdontaskm3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/impactor/package.nix | 112 +++++++++++++++++++++++++++
 1 file changed, 112 insertions(+)
 create mode 100644 pkgs/by-name/im/impactor/package.nix

diff --git a/pkgs/by-name/im/impactor/package.nix b/pkgs/by-name/im/impactor/package.nix
new file mode 100644
index 000000000000..e7f1b6148c6c
--- /dev/null
+++ b/pkgs/by-name/im/impactor/package.nix
@@ -0,0 +1,112 @@
+{
+  atk,
+  autoPatchelfHook,
+  cairo,
+  dbus,
+  fetchFromGitHub,
+  gdk-pixbuf,
+  glib,
+  gtk3,
+  harfbuzz,
+  lib,
+  libappindicator,
+  libayatana-appindicator,
+  libgit2,
+  libimobiledevice,
+  libimobiledevice-glue,
+  libsoup_3,
+  makeWrapper,
+  openssl,
+  pango,
+  pkg-config,
+  rustPlatform,
+  usbmuxd,
+  zenity,
+  zlib,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "impactor";
+  version = "2.6.0";
+
+  src = fetchFromGitHub {
+    owner = "claration";
+    repo = "Impactor";
+    tag = "v${finalAttrs.version}";
+    sha256 = "sha256-ahKJ3NRZvyLhhEYtH0fB2s7yF3HsD3WrTaA1O1knFsg=";
+  };
+
+  cargoHash = "sha256-W5AKdOjUOtggDnzKno4U40DXbComVUj0mFXRcQ8abqc=";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    makeWrapper
+    pkg-config
+  ];
+
+  buildInputs = [
+    atk
+    cairo
+    dbus
+    gdk-pixbuf
+    glib
+    gtk3
+    harfbuzz
+    libappindicator
+    libayatana-appindicator
+    libgit2
+    libimobiledevice
+    libimobiledevice-glue
+    libsoup_3
+    openssl
+    pango
+    usbmuxd
+    zenity
+    zlib
+  ];
+
+  propaguatedBuildInputs = [
+    libimobiledevice
+    libimobiledevice-glue
+    usbmuxd
+    zenity
+  ];
+
+  postInstall = ''
+    mv $out/bin/plumeimpactor $out/bin/impactor
+    wrapProgram $out/bin/impactor \
+      --prefix LD_LIBRARY_PATH : ${
+        lib.makeLibraryPath [
+          libappindicator
+          libayatana-appindicator
+          libimobiledevice
+          libimobiledevice-glue
+          libsoup_3
+          usbmuxd
+          zenity
+        ]
+      } \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          libimobiledevice
+          libimobiledevice-glue
+          usbmuxd
+          zenity
+        ]
+      }
+  '';
+
+  meta = {
+    description = "Feature rich iOS/tvOS sideloading application written in Rust.";
+    homepage = "https://github.com/claration/Impactor";
+    maintainers = with lib.maintainers; [ idkdontaskm3 ];
+    mainProgram = "impactor";
+    license = with lib.licenses; [
+      mit
+      bsd3
+    ];
+  };
+})
