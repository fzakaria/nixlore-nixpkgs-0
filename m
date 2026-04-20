From: "Alexander Sieg" <alex@xanderio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] odoo18: 18.0.20250506 -> 18.0.20260420
Date: Mon, 20 Apr 2026 11:01:34 +0000
Message-ID: <511715.patch.f463b2681f9a@nixpkgs.nixlore.dev>
In-Reply-To: <511715@nixpkgs.nixlore.dev>
References: <511715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511715/commits/f463b2681f9a387b7d6886e591714f945e215f7a
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/od/odoo18/package.nix | 6 +++---
 pkgs/by-name/od/odoo18/update.sh   | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/od/odoo18/package.nix b/pkgs/by-name/od/odoo18/package.nix
index 239e06fd092c..8716eb2f214c 100644
--- a/pkgs/by-name/od/odoo18/package.nix
+++ b/pkgs/by-name/od/odoo18/package.nix
@@ -9,7 +9,7 @@
 
 let
   odoo_version = "18.0";
-  odoo_release = "20250506";
+  odoo_release = "20260420";
   python = python312.override {
     self = python;
   };
@@ -21,9 +21,9 @@ python.pkgs.buildPythonApplication rec {
 
   src = fetchzip {
     # find latest version on https://nightly.odoo.com/${odoo_version}/nightly/src
-    url = "https://nightly.odoo.com/${odoo_version}/nightly/src/odoo_${version}.zip";
+    url = "https://nightly.odoo.com/${odoo_version}/nightly/src/odoo_${version}.tar.gz";
     name = "odoo-${version}";
-    hash = "sha256-rNG0He+51DnRT5g1SovGZ9uiE1HWXtcmAybcadBMjY4="; # odoo
+    hash = "sha256-+ilM07s33pdwZc3XoAXbID7MRz/m6PHnzjHzi183eyM="; # odoo
   };
 
   makeWrapperArgs = [
diff --git a/pkgs/by-name/od/odoo18/update.sh b/pkgs/by-name/od/odoo18/update.sh
index 2265f9048c0e..491b64cbbb73 100755
--- a/pkgs/by-name/od/odoo18/update.sh
+++ b/pkgs/by-name/od/odoo18/update.sh
@@ -27,6 +27,6 @@ fi
 
 cd "$SCRIPT_DIR"
 
-sed -ri "s| hash.+ # odoo| hash = \"$(nix-prefetch -q fetchzip --option extra-experimental-features flakes --url "https://nightly.odoo.com/${VERSION}/nightly/src/odoo_${latestVersion}.zip")\"; # odoo|g" package.nix
+sed -ri "s| hash.+ # odoo| hash = \"$(nix-prefetch -q fetchzip --option extra-experimental-features flakes --url "https://nightly.odoo.com/${VERSION}/nightly/src/odoo_${latestVersion}.tar.gz")\"; # odoo|g" package.nix
 sed -ri "s|odoo_version = .+|odoo_version = \"$VERSION\";|" package.nix
 sed -ri "s|odoo_release = .+|odoo_release = \"$RELEASE\";|" package.nix
