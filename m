From: "Svenum" <s.ziegler@holypenguin.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pelican-panel: 1.0.0-rc.3 -> 1.0.0-rc.4
Date: Thu, 19 Nov 2026 20:22:38 +0000
Message-ID: <590581.patch.fd042c74e3c2@nixpkgs.nixlore.dev>
In-Reply-To: <590581@nixpkgs.nixlore.dev>
References: <590581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590581/commits/fd042c74e3c29815cb8479399b2ecfb89c0ba67f
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../disable-panel-update-button.patch              | 14 --------------
 pkgs/by-name/pe/pelican-panel/package.nix          |  9 +++------
 2 files changed, 3 insertions(+), 20 deletions(-)
 delete mode 100644 pkgs/by-name/pe/pelican-panel/disable-panel-update-button.patch

diff --git a/pkgs/by-name/pe/pelican-panel/disable-panel-update-button.patch b/pkgs/by-name/pe/pelican-panel/disable-panel-update-button.patch
deleted file mode 100644
index 4e4852947ca6..000000000000
--- a/pkgs/by-name/pe/pelican-panel/disable-panel-update-button.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-diff --git a/app/Filament/Admin/Widgets/UpdateWidget.php b/app/Filament/Admin/Widgets/UpdateWidget.php
---- a/app/Filament/Admin/Widgets/UpdateWidget.php
-+++ b/app/Filament/Admin/Widgets/UpdateWidget.php
-@@ -91,9 +91,8 @@
-                                     ->markdown(),
-                             ]),
-                     ])
-                     ->headerActions([
--                        $this->updateAction($latestVersion, $isContainer),
-                         Action::make('db_update')
-                             ->label(trans('admin/dashboard.sections.intro-update-available.button_guide'))
-                             ->icon(TablerIcon::ClipboardText)
-                             ->button()
-
diff --git a/pkgs/by-name/pe/pelican-panel/package.nix b/pkgs/by-name/pe/pelican-panel/package.nix
index 30cf2e00d220..8c6fb02c12a2 100644
--- a/pkgs/by-name/pe/pelican-panel/package.nix
+++ b/pkgs/by-name/pe/pelican-panel/package.nix
@@ -15,13 +15,13 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   name = "${finalAttrs.pname}-${finalAttrs.version}";
 
   pname = "pelican-panel";
-  version = "1.0.0-rc.3";
+  version = "1.0.0-rc.4";
 
   src = fetchFromGitHub {
     owner = "pelican";
     repo = "panel";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/MBgoWFM1PIs+cXz+QIaFkqMr91k4cONRiSsXpDSmAw=";
+    hash = "sha256-Ic3ldf0W2FLGFA9v2Oq+1NVj/m7tcnnZyhoo0MYCq7U=";
   };
 
   buildInputs = [ php85 ];
@@ -41,13 +41,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       version
       ;
     strictDeps = true;
-    vendorHash = "sha256-XDchcBj915MTru1fYB2anxApufnbV2UVtjMic+Gx2Pg=";
+    vendorHash = "sha256-dljZJ800563NHufyXrJfD/TLGRtyVrc0LYQp1Cr7eRY=";
   };
 
   patches = [
-    # Disable panel one-click update button as it is not possible within NixOS
-    ./disable-panel-update-button.patch
-
     # Disable plugin page until support was added in NixOS module
     ./disable-plugin-page.patch
   ];
