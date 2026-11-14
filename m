From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/28] gtk3: add cpe information
Date: Sat, 14 Nov 2026 00:10:49 +0000
Message-ID: <587903.patch.16b483bd4725@nixpkgs.nixlore.dev>
In-Reply-To: <587903@nixpkgs.nixlore.dev>
References: <587903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587903/commits/16b483bd4725fa8b6de30f1665f74091ace53a5a
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gt/gtk3/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gt/gtk3/package.nix b/pkgs/by-name/gt/gtk3/package.nix
index caf422e37a26..cd16a9e5b312 100644
--- a/pkgs/by-name/gt/gtk3/package.nix
+++ b/pkgs/by-name/gt/gtk3/package.nix
@@ -295,6 +295,9 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "https://www.gtk.org/";
     license = lib.licenses.lgpl2Plus;
+    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "gnome" finalAttrs.version // {
+      product = "gtk";
+    };
     teams = [ lib.teams.gnome ];
     pkgConfigModules = [
       "gdk-3.0"
