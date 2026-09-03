From: "Mikilio" <official.mikilio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] rosecFull: remove
Date: Thu, 03 Sep 2026 10:54:59 +0000
Message-ID: <559492.patch.8a5bdb35c22a@nixpkgs.nixlore.dev>
In-Reply-To: <559492@nixpkgs.nixlore.dev>
References: <559492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559492/commits/8a5bdb35c22a3e1f3232727cda63b569d46337ca
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rosecd cannot load the bundled wasm providers from the nix store, and the
providers are marked broken pending upstream support for build-time trusted
provider directories.
---
 pkgs/top-level/aliases.nix      | 1 +
 pkgs/top-level/all-packages.nix | 8 --------
 2 files changed, 1 insertion(+), 8 deletions(-)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 9f42e126081e..fff0ba9b373b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2299,6 +2299,7 @@ mapAliases {
   romdirfs = throw "'romdirfs' has been removed as it is unmaintained, and depends on fuse2"; # Added 2026-05-05
   root5 = throw "root5 has been removed from nixpkgs because it's a legacy version"; # Added 2025-07-17
   rose-pine-gtk-theme = throw "'rose-pine-gtk-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
+  rosecFull = throw "rosecFull has been removed: rosecd cannot load its bundled wasm providers from the nix store"; # Added 2026-09-25
   rote = throw "rote has been removed due to lack of upstream maintenance"; # Added 2025-09-10
   rott = throw "'rott' has been dropped in favor of its maintained fork 'taradino'"; # Added 2026-01-25
   rott-shareware = throw "'rott-shareware' has been dropped in favor of its maintained fork 'taradino-shareware'"; # Added 2026-01-25
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 95347665390a..51f71d5b1fa8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2777,14 +2777,6 @@ with pkgs;
 
   rmate = rubyPackages.rmate;
 
-  rosecFull = pkgs.rosec.override {
-    provider = with pkgsCross.wasi32; [
-      rosec-bitwarden-pm
-      rosec-bitwarden-sm
-      rosec-gnome-keyring
-    ];
-  };
-
   rpatool = with python3Packages; toPythonApplication rpatool;
 
   rpm = callPackage ../tools/package-management/rpm {
