From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] numix-gtk-theme: reinit at 0-unstable-2021-06-08
Date: Tue, 29 Sep 2026 23:15:55 +0000
Message-ID: <568424.patch.05588fa2199b@nixpkgs.nixlore.dev>
In-Reply-To: <568424@nixpkgs.nixlore.dev>
References: <568424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568424/commits/05588fa2199bfd081242cce781e300595f877c9c
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/nu/numix-gtk-theme/package.nix | 55 +++++++++++++++++++++
 pkgs/top-level/aliases.nix                  |  1 -
 2 files changed, 55 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/nu/numix-gtk-theme/package.nix

diff --git a/pkgs/by-name/nu/numix-gtk-theme/package.nix b/pkgs/by-name/nu/numix-gtk-theme/package.nix
new file mode 100644
index 000000000000..fbe91939b275
--- /dev/null
+++ b/pkgs/by-name/nu/numix-gtk-theme/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  gdk-pixbuf,
+  glib,
+  libxml2,
+  nix-update-script,
+  sassc,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "numix-gtk-theme";
+  version = "0-unstable-2021-06-08";
+
+  src = fetchFromGitHub {
+    owner = "numixproject";
+    repo = "numix-gtk-theme";
+    rev = "ad4b345cb19edba96bec72d6dc97ed1b568755a8";
+    hash = "sha256-7KX5xC6Gr6azqL2qyc8rYb3q9UhcGco2uEfltsQ+mgo=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  dontConfigure = true;
+
+  nativeBuildInputs = [
+    gdk-pixbuf
+    glib
+    libxml2
+    sassc
+  ];
+
+  postPatch = ''
+    patchShebangs scripts
+
+    substituteInPlace Makefile \
+      --replace-fail '$(DESTDIR)'/usr $out
+
+    # The GTK2 theme needs gtk-engine-murrine, which is no longer packaged.
+    substituteInPlace scripts/utils.sh \
+      --replace-fail 'assets gtk-2.0 metacity-1' 'assets metacity-1'
+  '';
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "Modern flat theme with a combination of light and dark elements (GNOME, Unity, Xfce and Openbox)";
+    homepage = "https://numixproject.github.io";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ FlorianFranzen ];
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 4d37d58656ef..34244aca871b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1918,7 +1918,6 @@ mapAliases {
   nufraw = throw "'nufraw' has been removed as the UI depended on the deprecated GTK2 engine."; # Added 2026-08-03
   nufraw-thumbnailer = throw "'nufraw-thumbnailer' has been removed as the UI depended on the deprecated GTK2 engine."; # Added 2026-08-03
   nuget-to-nix = throw "nuget-to-nix has been removed as it was deprecated in favor of nuget-to-json. Please use nuget-to-json instead"; # Added 2025-08-28
-  numix-gtk-theme = throw "'numix-gtk-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   numix-solarized-gtk-theme = throw "'numix-solarized-gtk-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   numix-sx-gtk-theme = throw "'numix-sx-gtk-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   nushellFull = throw "'nushellFull' has been renamed to/replaced by 'nushell'"; # Converted to throw 2025-10-27
