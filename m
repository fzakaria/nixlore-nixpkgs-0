From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kapitano: remove kapitano
Date: Mon, 20 Oct 2025 18:07:56 +0000
Message-ID: <453933.patch.49af74ba0db8@nixpkgs.nixlore.dev>
In-Reply-To: <453933@nixpkgs.nixlore.dev>
References: <453933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453933/commits/49af74ba0db83933428f467ebb2ecd30537cce8c
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kapitano/package.nix | 75 ----------------------------
 pkgs/top-level/aliases.nix           |  1 +
 2 files changed, 1 insertion(+), 75 deletions(-)
 delete mode 100644 pkgs/by-name/ka/kapitano/package.nix

diff --git a/pkgs/by-name/ka/kapitano/package.nix b/pkgs/by-name/ka/kapitano/package.nix
deleted file mode 100644
index 6dbcfe1e8643..000000000000
--- a/pkgs/by-name/ka/kapitano/package.nix
+++ /dev/null
@@ -1,75 +0,0 @@
-{
-  lib,
-  fetchFromGitea,
-  meson,
-  ninja,
-  pkg-config,
-  glib,
-  gtk4,
-  libadwaita,
-  python3Packages,
-  clamav,
-  appstream-glib,
-  desktop-file-utils,
-  libxml2,
-  gobject-introspection,
-  wrapGAppsHook4,
-  librsvg,
-}:
-python3Packages.buildPythonApplication rec {
-  pname = "kapitano";
-  version = "1.1.5";
-  pyproject = false;
-
-  src = fetchFromGitea {
-    domain = "codeberg.org";
-    owner = "zynequ";
-    repo = "Kapitano";
-    tag = version;
-    hash = "sha256-eX35ZR2O56NwoFnqGNZi2lNUpoBvaYZqFh69dQ+Eng0=";
-    fetchLFS = true;
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    desktop-file-utils
-    libxml2
-    pkg-config
-    appstream-glib
-    wrapGAppsHook4
-    gobject-introspection
-  ];
-
-  buildInputs = [
-    glib
-    gtk4
-    libadwaita
-    librsvg
-  ];
-
-  dependencies = with python3Packages; [ pygobject3 ];
-
-  postPatch = ''
-    substituteInPlace src/config/paths_config.py \
-      --replace-fail 'USER_DATA_DIR = GLib.get_user_data_dir()' 'USER_DATA_DIR = os.path.join(GLib.get_user_data_dir(), "kapitano"); os.makedirs(USER_DATA_DIR, exist_ok=True)'
-  '';
-
-  dontWrapGApps = true;
-
-  preFixup = ''
-    makeWrapperArgs+=(
-      ''${gappsWrapperArgs[@]}
-      --prefix PATH : "${lib.makeBinPath [ clamav ]}"
-    )
-  '';
-
-  meta = {
-    description = "Modern ClamAV front-end that uses gtk4/libadwaita";
-    homepage = "https://codeberg.org/zynequ/Kapitano";
-    mainProgram = "kapitano";
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ lonerOrz ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index e4ef545384ed..b058c7c21370 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1288,6 +1288,7 @@ mapAliases {
   kanidm_1_3 = throw "'kanidm_1_3' has been removed as it has reached end of life"; # Added 2025-03-10
   kanidm_1_4 = throw "'kanidm_1_4' has been removed as it has reached end of life"; # Added 2025-06-18
   kanidmWithSecretProvisioning_1_4 = throw "'kanidmWithSecretProvisioning_1_4' has been removed as it has reached end of life"; # Added 2025-06-18
+  kapitano = throw "'kapitano' has been removed, as it is unmaintained upstream"; # Added 2025-10-29
   kbibtex = throw "'kbibtex' has been removed, as it is unmaintained upstream"; # Added 2025-08-30
   kcli = throw "kcli has been removed because it has been marked as broken since at least November 2024."; # Added 2025-09-28
   kdbplus = throw "'kdbplus' has been removed from nixpkgs"; # Added 2024-05-06
