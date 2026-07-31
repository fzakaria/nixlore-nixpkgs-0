From: "Mershl" <mweires@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Revert "yaru-theme: remove"
Date: Fri, 31 Jul 2026 15:21:45 +0000
Message-ID: <547796.patch.910a5486ba5a@nixpkgs.nixlore.dev>
In-Reply-To: <547796@nixpkgs.nixlore.dev>
References: <547796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547796/commits/910a5486ba5aa1fc293669f537bb6ec42b7ff5c4
X-GitHub-Login: Mershl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 399153218eaf897c6f286327ad91d8faddae5699.
---
 pkgs/by-name/ya/yaru-theme/package.nix | 63 ++++++++++++++++++++++++++
 pkgs/top-level/aliases.nix             |  1 -
 2 files changed, 63 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/ya/yaru-theme/package.nix

diff --git a/pkgs/by-name/ya/yaru-theme/package.nix b/pkgs/by-name/ya/yaru-theme/package.nix
new file mode 100644
index 000000000000..9474dfbdde83
--- /dev/null
+++ b/pkgs/by-name/ya/yaru-theme/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  sassc,
+  pkg-config,
+  glib,
+  ninja,
+  python3,
+  gtk3,
+  gnome-themes-extra,
+  gtk-engine-murrine,
+  humanity-icon-theme,
+  hicolor-icon-theme,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "yaru";
+  version = "25.10.3";
+
+  src = fetchFromGitHub {
+    owner = "ubuntu";
+    repo = "yaru";
+    rev = finalAttrs.version;
+    hash = "sha256-3cSVPObfmr62S6yTD2c8AO3s7lxb9KFVuYSydTIJ1jE=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    sassc
+    pkg-config
+    glib
+    ninja
+    python3
+  ];
+  buildInputs = [
+    gtk3
+    gnome-themes-extra
+  ];
+  propagatedBuildInputs = [
+    humanity-icon-theme
+    hicolor-icon-theme
+  ];
+  propagatedUserEnvPkgs = [ gtk-engine-murrine ];
+
+  dontDropIconThemeCache = true;
+
+  postPatch = "patchShebangs .";
+
+  meta = {
+    description = "Ubuntu community theme 'yaru' - default Ubuntu theme since 18.10";
+    homepage = "https://github.com/ubuntu/yaru";
+    license = with lib.licenses; [
+      cc-by-sa-40
+      gpl3Plus
+      lgpl21Only
+      lgpl3Only
+    ];
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ moni ];
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8136fbc74b0d..193802f82bc4 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2916,7 +2916,6 @@ mapAliases {
   yarGen = warnAlias "'yarGen' has been renamed to 'yargen'" yargen; # Added 2026-02-12
   yarn2nix = throw "'yarn2nix' and its tooling has been removed as it was unusable within nodePackages. Use the standard yarn v1 hooks available in nixpkgs instead."; # Added 2026-04-25
   yarn2nix-moretea = throw "'yarn2nix' and its tooling has been removed as it was unusable within nodePackages. Use the standard yarn v1 hooks available in nixpkgs instead."; # Added 2026-04-25
-  yaru-theme = throw "'yaru-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   yeahwm = throw "'yeahwm' has been removed, as it was broken and unmaintained upstream."; # Added 2025-06-12
   yojimbo = throw "'yojimbo' has been removed as it used an EOL TLS library and was broken."; # Added 2026-05-06
   yosys-synlig = throw "yosys-synlig has been removed because it is unmaintained upstream and incompatible with current Yosys versions."; # Added 2026-01-06
