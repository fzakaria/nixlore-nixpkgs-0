From: "barsikus007" <barsikus07@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libfprint-goodixtls-27c6-521d: init at 1.94.9
Date: Tue, 16 Dec 2025 20:42:59 +0000
Message-ID: <471454.patch.af01c318cb09@nixpkgs.nixlore.dev>
In-Reply-To: <471454@nixpkgs.nixlore.dev>
References: <471454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471454/commits/af01c318cb095988914b4f19d77c59dcdae50f7e
X-GitHub-Login: barsikus007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libfprint-goodixtls-27c6-521d/package.nix | 86 +++++++++++++++++++
 1 file changed, 86 insertions(+)
 create mode 100644 pkgs/by-name/li/libfprint-goodixtls-27c6-521d/package.nix

diff --git a/pkgs/by-name/li/libfprint-goodixtls-27c6-521d/package.nix b/pkgs/by-name/li/libfprint-goodixtls-27c6-521d/package.nix
new file mode 100644
index 000000000000..6c1e40715465
--- /dev/null
+++ b/pkgs/by-name/li/libfprint-goodixtls-27c6-521d/package.nix
@@ -0,0 +1,86 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  cmake,
+  gtk-doc,
+  doctest,
+
+  glib,
+  gusb,
+  gobject-introspection,
+
+  pixman,
+  openssl,
+  libgudev,
+  libfprint,
+
+  withTests ? false,
+  cairo,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libfprint-goodixtls-27c6-521d";
+  version = "1.94.9";
+
+  src = fetchFromGitHub {
+    owner = "barsikus007";
+    repo = "libfprint";
+    rev = "merge/upstream-${finalAttrs.version}";
+    hash = "sha256-Zov/PfvKBfnoRUyUGsOsofrTt80kHq0eKCKlRXyvnio=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    cmake
+    gtk-doc
+    doctest
+  ];
+  buildInputs = [
+    glib
+    gusb
+    gobject-introspection
+
+    pixman
+    openssl
+    libgudev
+    libfprint
+  ]
+  ++ lib.optionals withTests [
+    cairo
+  ];
+
+  mesonBuildType = "release";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  # https://gcc.gnu.org/gcc-14/porting_to.html#incompatible-pointer-types
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
+
+  postPatch = ''
+    # disable building GObject Introspection repository
+    sed -i "8c       value: false)" ./meson_options.txt
+    # set correct udev rules path for nix
+    sed -i "16c       value: '$out/lib/udev')" ./meson_options.txt
+    # set correct udev hwdb path for nix
+    sed -i "24c       value: '$out/lib/udev')" ./meson_options.txt
+    # don't build API docs
+    sed -i "32c       value: false)" ./meson_options.txt
+  ''
+  + lib.strings.optionalString (!withTests) ''
+    # don't install tests
+    sed -i "36c       value: false)" ./meson_options.txt
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/infinytum/libfprint/tree/driver/goodix-521d";
+    description = "(27c6:521d) Library for fingerprint readers";
+    license = licenses.lgpl21Only;
+    maintainers = with maintainers; [ barsikus007 ];
+    platforms = platforms.linux;
+  };
+})
