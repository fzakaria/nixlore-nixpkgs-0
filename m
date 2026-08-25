From: =?utf-8?q?He=CC=84sperus?= <hesprs@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mactahoe-icon-theme: init at 2026-09-10
Date: Tue, 25 Aug 2026 02:17:31 +0000
Message-ID: <556285.patch.c8d626e94a68@nixpkgs.nixlore.dev>
In-Reply-To: <556285@nixpkgs.nixlore.dev>
References: <556285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556285/commits/c8d626e94a68584294db7416cd7d723363eb40c6
X-GitHub-Login: hesprs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ma/mactahoe-icon-theme/package.nix        | 81 +++++++++++++++++++
 1 file changed, 81 insertions(+)
 create mode 100644 pkgs/by-name/ma/mactahoe-icon-theme/package.nix

diff --git a/pkgs/by-name/ma/mactahoe-icon-theme/package.nix b/pkgs/by-name/ma/mactahoe-icon-theme/package.nix
new file mode 100644
index 000000000000..799636885248
--- /dev/null
+++ b/pkgs/by-name/ma/mactahoe-icon-theme/package.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  gtk3,
+  hicolor-icon-theme,
+  jdupes,
+  boldPanelIcons ? false,
+  themeVariants ? [ ],
+}:
+
+let
+  pname = "mactahoe-icon-theme";
+in
+lib.checkListOfEnum "${pname}: theme variants"
+  [
+    "default"
+    "blue"
+    "purple"
+    "green"
+    "red"
+    "orange"
+    "yellow"
+    "grey"
+    "nord"
+    "all"
+  ]
+  themeVariants
+
+  stdenvNoCC.mkDerivation
+  rec {
+    inherit pname;
+    version = "2026-09-10";
+
+    strictDeps = true;
+    __structuredAttrs = true;
+
+    src = fetchFromGitHub {
+      owner = "vinceliuice";
+      repo = "MacTahoe-icon-theme";
+      tag = "${version}";
+      hash = "sha256-NAahlBOYub0QlqkYStamoCbyWh+H5JG/iFm4Ws9EU3A=";
+    };
+
+    nativeBuildInputs = [
+      gtk3
+      jdupes
+    ];
+
+    buildInputs = [ hicolor-icon-theme ];
+
+    # These fixup steps are slow and unnecessary
+    dontPatchELF = true;
+    dontRewriteSymlinks = true;
+    dontDropIconThemeCache = true;
+
+    postPatch = ''
+      patchShebangs install.sh
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      ./install.sh --dest $out/share/icons \
+        --name MacTahoe \
+        --theme ${toString themeVariants} \
+        ${lib.optionalString boldPanelIcons "--bold"}
+
+      jdupes --link-soft --recurse $out/share
+
+      runHook postInstall
+    '';
+
+    meta = {
+      description = "MacOS Tahoe style icon theme for Linux desktops";
+      homepage = "https://github.com/vinceliuice/MacTahoe-icon-theme";
+      license = lib.licenses.gpl3Only;
+      platforms = lib.platforms.linux;
+      maintainers = with lib.maintainers; [ hesprs ];
+    };
+  }
