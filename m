From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stilo-themes: reinit at 4.0
Date: Wed, 30 Sep 2026 02:03:14 +0000
Message-ID: <568462.patch.2e815759e511@nixpkgs.nixlore.dev>
In-Reply-To: <568462@nixpkgs.nixlore.dev>
References: <568462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568462/commits/2e815759e5112ef8e6b1c06001801a33165ad4b1
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/st/stilo-themes/package.nix | 52 ++++++++++++++++++++++++
 pkgs/top-level/aliases.nix               |  1 -
 2 files changed, 52 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/st/stilo-themes/package.nix

diff --git a/pkgs/by-name/st/stilo-themes/package.nix b/pkgs/by-name/st/stilo-themes/package.nix
new file mode 100644
index 000000000000..7249dc586368
--- /dev/null
+++ b/pkgs/by-name/st/stilo-themes/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  sassc,
+  fetchpatch2,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "stilo-themes";
+  version = "4.0";
+
+  src = fetchFromGitHub {
+    owner = "lassekongo83";
+    repo = "stilo-themes";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-YKEDXrOAn7pGWb0VcOx7cKHnuX120yPzqtUVnzyLrDQ=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    sassc
+  ];
+
+  # Backport the gtk2 option, which is merged upstream but not in a release.
+  patches = [
+    (fetchpatch2 {
+      url = "https://github.com/lassekongo83/stilo-themes/commit/0f9ac3ec6858fe3a9d9c7fc69b2d54eca624d409.patch";
+      hash = "sha256-PUk7GghCQBBdV0T5vF3GoAKZY1WD7Oj57R8b0H9VzBc=";
+    })
+  ];
+
+  # The GTK2 themes need gtk-engine-murrine, which is no longer packaged.
+  mesonFlags = [ (lib.mesonBool "gtk2" false) ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Minimalistic GTK, gnome shell and Xfce themes";
+    homepage = "https://github.com/lassekongo83/stilo-themes";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ FlorianFranzen ];
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 4d37d58656ef..c64b7a0fd995 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2472,7 +2472,6 @@ mapAliases {
   steamPackages.steam-fhsenv = throw "'steamPackages.steam-fhsenv' has been renamed to/replaced by 'steam'"; # Converted to throw 2025-10-27
   steamPackages.steam-fhsenv-small = throw "'steamPackages.steam-fhsenv-small' has been renamed to/replaced by 'steam'"; # Converted to throw 2025-10-27
   steamPackages.steamcmd = throw "'steamPackages.steamcmd' has been renamed to/replaced by 'steamcmd'"; # Converted to throw 2025-10-27
-  stilo-themes = throw "'stilo-themes' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   storeBackup = storebackup; # Added 2026-07-05
   StormLib = throw "'StormLib' has been renamed to/replaced by 'stormlib'"; # Converted to throw 2025-10-27
   stract = throw "'stract' has been removed because the upstream project was archived on 2026-04-02"; # Added 2026-07-28
