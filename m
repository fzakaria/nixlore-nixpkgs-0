From: "Anomalocaridid" <29845794+Anomalocaridid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tclPackages.gtkttk: init at 0.9
Date: Tue, 03 Mar 2026 02:32:30 +0000
Message-ID: <496063.patch.a016be1d6e45@nixpkgs.nixlore.dev>
In-Reply-To: <496063@nixpkgs.nixlore.dev>
References: <496063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496063/commits/a016be1d6e4537631d27e2084c4e60bbb25f96e3
X-GitHub-Login: Anomalocaridid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tcl-modules/by-name/gt/gtkttk/package.nix | 62 +++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/development/tcl-modules/by-name/gt/gtkttk/package.nix

diff --git a/pkgs/development/tcl-modules/by-name/gt/gtkttk/package.nix b/pkgs/development/tcl-modules/by-name/gt/gtkttk/package.nix
new file mode 100644
index 000000000000..9d61e18fc0d4
--- /dev/null
+++ b/pkgs/development/tcl-modules/by-name/gt/gtkttk/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  mkTclDerivation,
+  tk,
+  gtk2,
+  gtk_engines,
+  gdk-pixbuf-xlib,
+  nix-update-script,
+}:
+mkTclDerivation rec {
+  pname = "gtkttk";
+  version = "0.9";
+
+  src = fetchFromGitHub {
+    owner = "Geballin";
+    repo = "gtkTtk";
+    tag = version;
+    hash = "sha256-gSqd9FatF4q06r5TrhSGVJ+vh0ybNv8/9AP68v7pW1E=";
+  };
+
+  # Tk's private headers are required but Tk's src is a tarball, so it needs to be unpacked
+  postUnpack = ''
+    unpackFile "${tk.src}"
+  '';
+
+  # Do not load GTK dynamically because it relies on hard-coded paths for library directories
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'SET ( LOAD_GTK_DYNAMICALLY ON )' 'SET ( LOAD_GTK_DYNAMICALLY OFF )'
+  '';
+
+  cmakeFlags = [
+    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5")
+  ];
+  preBuild = ''
+    NIX_CFLAGS_COMPILE+=" \
+    -I${gdk-pixbuf-xlib.dev}/include/gdk-pixbuf-2.0 \
+    -I$NIX_BUILD_TOP/tk${tk.version}/generic/ttk" \
+  '';
+
+  buildInputs = [
+    cmake
+    pkg-config
+    tk
+    gtk2
+    gtk_engines
+    gdk-pixbuf-xlib
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/Geballin/gtkTtk";
+    description = "TTK theme that gives Tk applications a native GTK look and feel";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ anomalocaris ];
+  };
+}
