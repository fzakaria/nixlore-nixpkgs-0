From: "ktechmidas" <daniel@ktechmidas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nmgui: init at 1.0.0
Date: Sat, 23 Aug 2025 10:46:36 +0000
Message-ID: <436160.patch.b65a6037444f@nixpkgs.nixlore.dev>
In-Reply-To: <436160@nixpkgs.nixlore.dev>
References: <436160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436160/commits/b65a6037444fc213e9e35e9016d7c70b0dc24b14
X-GitHub-Login: ktechmidas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nm/nmgui/package.nix | 82 +++++++++++++++++++++++++++++++
 1 file changed, 82 insertions(+)
 create mode 100644 pkgs/by-name/nm/nmgui/package.nix

diff --git a/pkgs/by-name/nm/nmgui/package.nix b/pkgs/by-name/nm/nmgui/package.nix
new file mode 100644
index 000000000000..c9841e537631
--- /dev/null
+++ b/pkgs/by-name/nm/nmgui/package.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  wrapGAppsHook4,
+  gobject-introspection,
+  gtk4,
+  glib,
+  makeDesktopItem,
+  copyDesktopItems,
+  networkmanager,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "nmgui";
+  version = "1.0.0";
+  format = "other";
+
+  src = fetchFromGitHub {
+    owner = "s-adi-dev";
+    repo = "nmgui";
+    tag = "v${version}";
+    hash = "sha256-HS/n40Ng8S5N14DtEH/upwlxdzwCoOEJA40EMdCcLw4=io";
+  };
+
+  nativeBuildInputs = [
+    wrapGAppsHook4
+    gobject-introspection
+    copyDesktopItems
+  ];
+
+  buildInputs = [
+    gtk4
+    glib
+  ];
+
+  dependencies = with python3Packages; [
+    pygobject3
+    nmcli
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "nmgui";
+      exec = "nmgui";
+      icon = "network-wireless-symbolic";
+      comment = "GTK4-based Network Manager GUI using nmcli";
+      desktopName = "NM GUI";
+      categories = [
+        "Network"
+        "GTK"
+      ];
+      startupNotify = true;
+    })
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/{bin,share/applications,opt/nmgui}
+    # Copy the app files
+    cp -r app $out/opt/nmgui/
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    makeWrapper ${python3Packages.python.interpreter} $out/bin/nmgui \
+      --add-flags "$out/opt/nmgui/app/main.py" \
+      --prefix PYTHONPATH : "$PYTHONPATH" \
+      "''${gappsWrapperArgs[@]}"
+  '';
+
+  meta = {
+    description = "Python library for interacting with NetworkManager CLI";
+    homepage = "https://github.com/s-adi-dev/nmgui";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ktechmidas ];
+    mainProgram = "nmgui";
+    inherit (networkmanager.meta) platforms;
+    changelog = "https://github.com/s-adi-dev/nmgui/releases/tag/v${version}";
+  };
+}
