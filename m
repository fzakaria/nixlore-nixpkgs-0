From: "lethargii" <l.sevault@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] laser: init at 0.5.0
Date: Thu, 29 Oct 2026 10:08:35 +0000
Message-ID: <580447.patch.b4c342e807e8@nixpkgs.nixlore.dev>
In-Reply-To: <580447@nixpkgs.nixlore.dev>
References: <580447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580447/commits/b4c342e807e8ec3ba6ccdea0d59517e9825c50c9
X-GitHub-Login: lethargii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/laser/package.nix | 77 +++++++++++++++++++++++++++++++
 1 file changed, 77 insertions(+)
 create mode 100644 pkgs/by-name/la/laser/package.nix

diff --git a/pkgs/by-name/la/laser/package.nix b/pkgs/by-name/la/laser/package.nix
new file mode 100644
index 000000000000..7833586e86e0
--- /dev/null
+++ b/pkgs/by-name/la/laser/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  fetchFromCodeberg,
+  wrapGAppsHook4,
+  meson,
+  ninja,
+  desktop-file-utils,
+  blueprint-compiler,
+  libadwaita,
+  gst_all_1,
+  gobject-introspection,
+  python3,
+  python3Packages,
+}:
+
+python3.pkgs.buildPythonApplication (finalAttrs: {
+  pname = "laser";
+  version = "0.5.0";
+  pyproject = false;
+
+  src = fetchFromCodeberg {
+    owner = "andreasknoben";
+    repo = "Laser";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-i/wBWyStp2TpqCFEZS59ORgMiAM8gXANp23macuTUFk=";
+  };
+
+  __structuredAttrs = true;
+
+  buildInputs = [
+    libadwaita
+    gst_all_1.gst-plugins-base
+  ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    blueprint-compiler
+    desktop-file-utils
+    wrapGAppsHook4
+    gobject-introspection
+  ];
+
+  build-system = [
+    python3Packages.setuptools
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    pygobject3
+    discid
+    musicbrainzngs
+    pycdio
+  ];
+
+  dontWrapGApps = true;
+
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+    $out/bin/laser --help > /dev/null
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    description = "A simple CD ripper for the GNOME desktop";
+    homepage = "https://codeberg.org/andreasknoben/Laser";
+    maintainers = with lib.maintainers; [ lethargii ];
+    changelog = "https://codeberg.org/andreasknoben/Laser/releases";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "laser";
+    platforms = lib.platforms.linux;
+  };
+})
