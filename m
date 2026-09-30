From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amber-theme: reinit at 3.38-1-unstable-2026-10-01
Date: Wed, 30 Sep 2026 02:03:20 +0000
Message-ID: <568464.patch.de2ff72da0a7@nixpkgs.nixlore.dev>
In-Reply-To: <568464@nixpkgs.nixlore.dev>
References: <568464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568464/commits/de2ff72da0a70f25de25cb2504402fd2403312e6
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/am/amber-theme/package.nix | 43 +++++++++++++++++++++++++
 pkgs/top-level/aliases.nix              |  1 -
 2 files changed, 43 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/am/amber-theme/package.nix

diff --git a/pkgs/by-name/am/amber-theme/package.nix b/pkgs/by-name/am/amber-theme/package.nix
new file mode 100644
index 000000000000..a15d5553fbe5
--- /dev/null
+++ b/pkgs/by-name/am/amber-theme/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  sassc,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "amber-theme";
+  version = "3.38-1-unstable-2026-10-01";
+
+  src = fetchFromGitHub {
+    owner = "lassekongo83";
+    repo = "amber-theme";
+    rev = "708503ddf3725205ccd810b6a54ef93fdf163d55";
+    hash = "sha256-cJ8C4X1pMxgqNlv/afYbsF/i162PI8+6xeInbah8qt8=";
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
+  # The GTK2 themes need gtk-engine-murrine, which is no longer packaged.
+  mesonFlags = [ (lib.mesonBool "gtk2" false) ];
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "GTK, gnome-shell and Xfce theme based on Ubuntu Ambiance";
+    homepage = "https://github.com/lassekongo83/amber-theme";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ FlorianFranzen ];
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 4d37d58656ef..1f4986148293 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -292,7 +292,6 @@ mapAliases {
   amazon-ecs-cli = throw "'amazon-ecs-cli' has been removed due to being unmaintained upstream"; # Added 2026-01-19
   amazon-qldb-shell = throw "'amazon-qldb-shell' has been removed due to being unmaintained upstream"; # Added 2025-07-30
   AMB-plugins = amb-plugins; # Added 2026-02-08
-  amber-theme = throw "'amber-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   amdvlk = throw "'amdvlk' has been removed since it was deprecated by AMD. Its replacement, RADV, is enabled by default."; # Added 2025-09-20
   ams-lv2 = throw "'ams-lv2' has been removed due to being archived upstream."; # Added 2025-10-26
   ananicy = throw "'ananicy' has been removed due to being archived upstream. Use ananicy-cpp instead."; # Added 2026-07-14
