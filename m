From: "zendo" <linzway@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whatip: drop
Date: Fri, 11 Dec 2026 10:20:29 +0000
Message-ID: <600726.patch.5ea00d48ff30@nixpkgs.nixlore.dev>
In-Reply-To: <600726@nixpkgs.nixlore.dev>
References: <600726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600726/commits/5ea00d48ff30bb9e790620aea06e9e8b6e767d1b
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whatip/package.nix | 65 ------------------------------
 pkgs/top-level/aliases.nix         |  1 +
 2 files changed, 1 insertion(+), 65 deletions(-)
 delete mode 100644 pkgs/by-name/wh/whatip/package.nix

diff --git a/pkgs/by-name/wh/whatip/package.nix b/pkgs/by-name/wh/whatip/package.nix
deleted file mode 100644
index f93bd0b8d217..000000000000
--- a/pkgs/by-name/wh/whatip/package.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{
-  lib,
-  fetchFromGitLab,
-  python3,
-  meson,
-  ninja,
-  pkg-config,
-  glib,
-  gtk4,
-  libadwaita,
-  librsvg,
-  blueprint-compiler,
-  gobject-introspection,
-  wrapGAppsHook4,
-  appstream-glib,
-  desktop-file-utils,
-}:
-
-python3.pkgs.buildPythonApplication (finalAttrs: {
-  pname = "whatip";
-  version = "1.2";
-
-  pyproject = false;
-
-  src = fetchFromGitLab {
-    domain = "gitlab.gnome.org";
-    owner = "GabMus";
-    repo = "whatip";
-    rev = finalAttrs.version;
-    hash = "sha256-gt/NKgnCpRoVmLvEJJq2geng4miM2g+YhXYEOm5pPTA=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    blueprint-compiler
-    wrapGAppsHook4
-    appstream-glib
-    desktop-file-utils
-    gobject-introspection
-  ];
-
-  buildInputs = [
-    glib
-    gtk4
-    librsvg
-    libadwaita
-  ];
-
-  propagatedBuildInputs = with python3.pkgs; [
-    netaddr
-    requests
-    pygobject3
-  ];
-
-  meta = {
-    description = "Info on your IP";
-    mainProgram = "whatip";
-    homepage = "https://gitlab.gnome.org/GabMus/whatip";
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ zendo ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index d5e0d4531ceb..77f46408fe9f 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2993,6 +2993,7 @@ mapAliases {
   welkin = throw "welkin was removed as it is unmaintained upstream"; # Added 2026-01-01
   wg-access-server = throw "'wg-access-server' was removed as it was unmaintained within nixpkgs"; # Added 2026-11-14
   whalebird = throw "'whalebird' has been removed because it was using an EOL electron version"; # Added 2026-03-20
+  whatip = throw "'whatip' has been removed as it was unmaintained upstream"; # Added 2026-12-11
   whatsapp-for-linux = throw "'whatsapp-for-linux' has been removed because it was unmaintained and archived upstream. Consider using 'karere' instead"; # Converted to throw 2025-10-27
   whisky = throw "'whisky' has been removed as it was archived upstream and its Wine download is no longer available"; # Added 2026-11-30
   whisper = throw "'whisper' was removed as it is unmaintained upstream and vendored insecure outdated libraries"; # Added 2026-05-01
