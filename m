From: "Ricardo Cruz" <ricardo.pdm.cruz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gnome-plots: init at 0.8.5
Date: Mon, 30 Mar 2026 10:09:18 +0000
Message-ID: <504949.patch.7d512ae03956@nixpkgs.nixlore.dev>
In-Reply-To: <504949@nixpkgs.nixlore.dev>
References: <504949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504949/commits/7d512ae039561417fa879329005f8857a4b711b4
X-GitHub-Login: rpmcruz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnome-plots/package.nix | 71 +++++++++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 pkgs/by-name/gn/gnome-plots/package.nix

diff --git a/pkgs/by-name/gn/gnome-plots/package.nix b/pkgs/by-name/gn/gnome-plots/package.nix
new file mode 100644
index 000000000000..67672da10d68
--- /dev/null
+++ b/pkgs/by-name/gn/gnome-plots/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+  wrapGAppsHook3,
+  gobject-introspection,
+  gtk3,
+  libadwaita,
+  libGL,
+  freetype,
+}:
+
+python3.pkgs.buildPythonApplication (finalAttrs: {
+  pname = "gnome-plots";
+  version = "0.8.5";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "alexhuntley";
+    repo = "Plots";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-GjNpaorxkkhZsqrKq4kO5nqF5+4I4tmSc023AZpY8Sw=";
+  };
+
+  nativeBuildInputs = [
+    gobject-introspection
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    libadwaita
+  ];
+
+  dependencies = with python3.pkgs; [
+    pygobject3
+    pyopengl
+    jinja2
+    numpy
+    lark
+    pyglm
+    freetype-py
+  ];
+
+  postInstall = ''
+    # Install desktop entry and icons
+    install -Dm644 res/com.github.alexhuntley.Plots.desktop \
+      $out/share/applications/com.github.alexhuntley.Plots.desktop
+    install -Dm644 res/com.github.alexhuntley.Plots.svg \
+      $out/share/icons/hicolor/scalable/apps/com.github.alexhuntley.Plots.svg
+    install -Dm644 res/com.github.alexhuntley.Plots-symbolic.svg \
+      $out/share/icons/hicolor/symbolic/apps/com.github.alexhuntley.Plots-symbolic.svg
+    install -Dm644 res/com.github.alexhuntley.Plots.metainfo.xml \
+      $out/share/metainfo/com.github.alexhuntley.Plots.metainfo.xml
+  '';
+
+  meta = with lib; {
+    description = "A graph plotting app for GNOME";
+    longDescription = ''
+      Plots makes it easy to visualise mathematical formulae. In addition to
+      basic arithmetic operations, it supports trigonometric, hyperbolic,
+      exponential and logarithmic functions, as well as arbitrary sums and
+      products. It can display polar equations, and both implicit and explicit
+      Cartesian equations. Uses OpenGL 3.3+.
+    '';
+    homepage = "https://github.com/alexhuntley/Plots";
+    license = licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ rpmcruz ];
+    mainProgram = "plots";
+    platforms = platforms.linux;
+  };
+})
