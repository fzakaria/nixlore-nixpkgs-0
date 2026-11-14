From: "Svenum" <s.ziegler@holypenguin.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pelican-panel: 1.0.0-rc.2 -> 1.0.0-rc.3
Date: Sat, 14 Nov 2026 17:30:15 +0000
Message-ID: <588283.patch.1c70fd62c295@nixpkgs.nixlore.dev>
In-Reply-To: <588283@nixpkgs.nixlore.dev>
References: <588283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588283/commits/1c70fd62c295c0c894b61b8e98738a5423204e59
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../disable-panel-update-button.patch            | 14 ++++++++++++++
 .../pe/pelican-panel/disable-plugin-page.patch   | 15 +++++++++++++++
 pkgs/by-name/pe/pelican-panel/package.nix        | 16 ++++++++++++----
 3 files changed, 41 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/pe/pelican-panel/disable-panel-update-button.patch
 create mode 100644 pkgs/by-name/pe/pelican-panel/disable-plugin-page.patch

diff --git a/pkgs/by-name/pe/pelican-panel/disable-panel-update-button.patch b/pkgs/by-name/pe/pelican-panel/disable-panel-update-button.patch
new file mode 100644
index 000000000000..4e4852947ca6
--- /dev/null
+++ b/pkgs/by-name/pe/pelican-panel/disable-panel-update-button.patch
@@ -0,0 +1,14 @@
+diff --git a/app/Filament/Admin/Widgets/UpdateWidget.php b/app/Filament/Admin/Widgets/UpdateWidget.php
+--- a/app/Filament/Admin/Widgets/UpdateWidget.php
++++ b/app/Filament/Admin/Widgets/UpdateWidget.php
+@@ -91,9 +91,8 @@
+                                     ->markdown(),
+                             ]),
+                     ])
+                     ->headerActions([
+-                        $this->updateAction($latestVersion, $isContainer),
+                         Action::make('db_update')
+                             ->label(trans('admin/dashboard.sections.intro-update-available.button_guide'))
+                             ->icon(TablerIcon::ClipboardText)
+                             ->button()
+
diff --git a/pkgs/by-name/pe/pelican-panel/disable-plugin-page.patch b/pkgs/by-name/pe/pelican-panel/disable-plugin-page.patch
new file mode 100644
index 000000000000..e3311dd5d877
--- /dev/null
+++ b/pkgs/by-name/pe/pelican-panel/disable-plugin-page.patch
@@ -0,0 +1,15 @@
+diff --git a/app/Filament/Admin/Resources/Plugins/PluginResource.php b/app/Filament/Admin/Resources/Plugins/PluginResource.php
+--- a/app/Filament/Admin/Resources/Plugins/PluginResource.php
++++ b/app/Filament/Admin/Resources/Plugins/PluginResource.php
+@@ -35,8 +35,10 @@
+     protected static string|BackedEnum|null $navigationIcon = TablerIcon::Packages;
+ 
+     protected static ?string $recordTitleAttribute = 'name';
+ 
++    protected static bool $shouldRegisterNavigation = false;
++
+     public static function getNavigationLabel(): string
+     {
+         return trans('admin/plugin.nav_title');
+     }
+
diff --git a/pkgs/by-name/pe/pelican-panel/package.nix b/pkgs/by-name/pe/pelican-panel/package.nix
index 13272774de11..30cf2e00d220 100644
--- a/pkgs/by-name/pe/pelican-panel/package.nix
+++ b/pkgs/by-name/pe/pelican-panel/package.nix
@@ -15,13 +15,13 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   name = "${finalAttrs.pname}-${finalAttrs.version}";
 
   pname = "pelican-panel";
-  version = "1.0.0-rc.2";
+  version = "1.0.0-rc.3";
 
   src = fetchFromGitHub {
     owner = "pelican";
     repo = "panel";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-m2WMlQBdH3M1uBXtIzWtYx+60ho3ZFBH9ssHlEOu2vA=";
+    hash = "sha256-/MBgoWFM1PIs+cXz+QIaFkqMr91k4cONRiSsXpDSmAw=";
   };
 
   buildInputs = [ php85 ];
@@ -41,12 +41,20 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       version
       ;
     strictDeps = true;
-    vendorHash = "sha256-5BGQX6dXv8lEIVGi5so71jmbMM5sDYFQFlX67XgkiDs=";
+    vendorHash = "sha256-XDchcBj915MTru1fYB2anxApufnbV2UVtjMic+Gx2Pg=";
   };
 
+  patches = [
+    # Disable panel one-click update button as it is not possible within NixOS
+    ./disable-panel-update-button.patch
+
+    # Disable plugin page until support was added in NixOS module
+    ./disable-plugin-page.patch
+  ];
+
   offlineCache = fetchYarnDeps {
     yarnLock = "${finalAttrs.src}/yarn.lock";
-    hash = "sha256-EVbyxhZhe6rKYY65HrU0fqE6m/tzKY7mjdgYvDDj8po=";
+    hash = "sha256-SJInvbGjDg3Ook8HDTBoiJqfRN1rN2pi9YBSGgDfv58=";
   };
 
   installPhase = ''
