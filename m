From: "repparw" <ubritos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pake: init at 3.2.16
Date: Fri, 29 Aug 2025 23:10:14 +0000
Message-ID: <438423.patch.fb22578b62b3@nixpkgs.nixlore.dev>
In-Reply-To: <438423@nixpkgs.nixlore.dev>
References: <438423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438423/commits/fb22578b62b31edb382f7ea3db0aa14aa0c7209e
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pake/package.nix | 93 ++++++++++++++++++++++++++++++++
 1 file changed, 93 insertions(+)
 create mode 100644 pkgs/by-name/pa/pake/package.nix

diff --git a/pkgs/by-name/pa/pake/package.nix b/pkgs/by-name/pa/pake/package.nix
new file mode 100644
index 000000000000..5aae2789e418
--- /dev/null
+++ b/pkgs/by-name/pa/pake/package.nix
@@ -0,0 +1,93 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  makeWrapper,
+  webkitgtk_6_0,
+  gtk3,
+  libsoup_2_4,
+  cairo,
+  gdk-pixbuf,
+  glib,
+  openssl,
+  dbus,
+  nodejs,
+}:
+
+let
+  pname = "pake";
+  version = "3.2.16";
+in
+rustPlatform.buildRustPackage rec {
+  inherit pname version;
+
+  src = fetchFromGitHub {
+    owner = "tw93";
+    repo = "Pake";
+    rev = "V${version}";
+    hash = "sha256-vPW8pWIg+8pYwrs0D0I9gC1mVJSfIel6VVtc5uS+q3c=";
+  };
+
+  cargoHash = "sha256-wicC8j8bMRLoe8bnUVP/hF9zgtimvvQefqOc130OPyA=";
+
+  nativeBuildInputs = [
+    pkg-config
+    makeWrapper
+    nodejs
+  ];
+
+  buildInputs = [
+    webkitgtk_6_0
+    gtk3
+    libsoup_2_4
+    cairo
+    gdk-pixbuf
+    glib
+    openssl
+    dbus
+  ];
+
+  sourceRoot = "source";
+
+  postPatch = ''
+    # Copy Cargo.lock from src-tauri to source root for cargo vendoring
+    cp src-tauri/Cargo.lock ./Cargo.lock
+  '';
+
+  preBuild = ''
+    export HOME="$TMPDIR/home"
+    mkdir -p "$HOME"
+
+    # Run npm install with proper permissions
+    if [ ! -f "package-lock.json" ]; then
+      echo "Error: package-lock.json not found"
+      echo "Current directory: $PWD"
+      echo "Contents:"
+      ls -la
+      exit 1
+    fi
+
+    # Install npm dependencies
+    npm ci
+
+    cd src-tauri
+  '';
+
+  # Wrap the binary with required environment variables
+  postInstall = ''
+    wrapProgram $out/bin/pake \
+      --prefix GIO_MODULE_DIR : "${glib.out}/lib/gio/modules" \
+      --prefix GDK_PIXBUF_MODULE_FILE : "${gdk-pixbuf.out}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache" \
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath buildInputs}
+  '';
+
+  meta = with lib; {
+    description = "Turn any webpage into a desktop app with Rust";
+    homepage = "https://github.com/tw93/Pake";
+    license = licenses.mit;
+    maintainers = with maintainers; [ repparw ];
+    platforms = platforms.linux;
+    mainProgram = "pake";
+  };
+}
