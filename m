From: "Moritz Hedtke" <Moritz.Hedtke@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/26] tmp
Date: Sun, 28 Sep 2025 16:07:51 +0000
Message-ID: <446934.patch.996fe0a58dd4@nixpkgs.nixlore.dev>
In-Reply-To: <446934@nixpkgs.nixlore.dev>
References: <446934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446934/commits/996fe0a58dd45378d1a5894c9365764de8ac7cb4
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gn/gnome-ponytail-daemon/package.nix      | 42 +++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/gn/gnome-ponytail-daemon/package.nix

diff --git a/pkgs/by-name/gn/gnome-ponytail-daemon/package.nix b/pkgs/by-name/gn/gnome-ponytail-daemon/package.nix
new file mode 100644
index 000000000000..71ee2dc79c56
--- /dev/null
+++ b/pkgs/by-name/gn/gnome-ponytail-daemon/package.nix
@@ -0,0 +1,42 @@
+{
+  stdenv,
+  lib,
+  fetchFromSourcehut,
+  meson,
+  ninja,
+  pkg-config,
+  wrapQtAppsHook,
+  qtbase,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gnome-ponytail-daemon";
+  version = "1.0.1";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "ofourdan";
+    repo = "gnome-ponytail-daemon";
+    rev = "9dd3bda1816de216219232b8f6baec9f2d423ec6";
+    hash = "";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    wrapQtAppsHook
+  ];
+
+  buildInputs = [
+  ];
+
+  meta = with lib; {
+    description = "Sort of a bridge for dogtail for GNOME on Wayland";
+    mainProgram = "gnome-ponytail-daemo";
+    homepage = "https://gitlab.gnome.org/ofourdan/gnome-ponytail-daemon";
+    license = licenses.gpl2Plus;
+    platforms = qtbase.meta.platforms;
+    maintainers = with maintainers; [ ];
+  };
+}
