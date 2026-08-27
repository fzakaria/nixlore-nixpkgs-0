From: "May Otto" <may@theghostsip.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] materia-theme-transparent: reinit without gtk-engine-murrine
Date: Thu, 27 Aug 2026 08:23:42 +0000
Message-ID: <556957.patch.1ba816482b50@nixpkgs.nixlore.dev>
In-Reply-To: <556957@nixpkgs.nixlore.dev>
References: <556957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556957/commits/1ba816482b5033aff82e0d57b812264312dfb525
X-GitHub-Login: marrobHD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ma/materia-theme-transparent/package.nix  | 34 +++++++++++++++++++
 pkgs/top-level/aliases.nix                    |  1 -
 2 files changed, 34 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/ma/materia-theme-transparent/package.nix

diff --git a/pkgs/by-name/ma/materia-theme-transparent/package.nix b/pkgs/by-name/ma/materia-theme-transparent/package.nix
new file mode 100644
index 000000000000..18dc12124421
--- /dev/null
+++ b/pkgs/by-name/ma/materia-theme-transparent/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  fetchFromGitHub,
+  materia-theme,
+  nix-update-script,
+  dart-sass,
+}:
+materia-theme.overrideAttrs (old: {
+  pname = "materia-theme-transparent";
+  version = "20210322-unstable-2021-05-10";
+
+  src = fetchFromGitHub {
+    owner = "ckissane";
+    repo = "materia-theme-transparent";
+    rev = "c5d95bbddd59a717bfc4976737af429a89ba74e0";
+    hash = "sha256-SuBt3DOVgxZdkcKWMysDF5S4A4y/VHZwRUmvtx8w52s=";
+  };
+
+  nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [
+    dart-sass
+  ];
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "Transparent Material Design theme for GNOME/GTK based desktop environments";
+    homepage = "https://github.com/ckissane/materia-theme-transparent";
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.all;
+    maintainers = [
+      lib.maintainers.marrobHD
+    ];
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 501a7666a423..429d3608061b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1630,7 +1630,6 @@ mapAliases {
   massif-visualizer = throw "'massif-visualizer' has been removed due to outdated KF5 dependencies."; # Added 2026-05-01
   mastodon-bot = throw "'mastodon-bot' has been removed because it was archived by upstream in 2021."; # Added 2025-11-07
   material-kwin-decoration = throw "'material-kwin-decoration' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
-  matheria-theme-transparent = throw "'matheria-theme-transparent' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   mathlibtools = throw "mathlibtools has been removed as it was archived upstream in 2023"; # Added 2025-07-09
   matomo_5 = throw "'matomo_5' has been renamed to/replaced by 'matomo'"; # Converted to throw 2025-10-27
   matrix-appservice-discord = throw "'matrix-appservice-discord' has been removed as it is no longer actively maintained upstream. Use the actively-maintained puppeting bridge 'mautrix-discord' instead"; # Added 2026-06-08
