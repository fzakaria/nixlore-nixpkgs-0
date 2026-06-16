From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nmstate: add updateScript for updating src and vendorTarball together
Date: Tue, 16 Jun 2026 01:09:48 +0000
Message-ID: <532152.patch.ebcf5be0fcf0@nixpkgs.nixlore.dev>
In-Reply-To: <532152@nixpkgs.nixlore.dev>
References: <532152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532152/commits/ebcf5be0fcf094c12d8ee1db34f6785b85deb5c3
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nm/nmstate/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/nm/nmstate/package.nix b/pkgs/by-name/nm/nmstate/package.nix
index fc5fe1b77e34..6b6e13312c3a 100644
--- a/pkgs/by-name/nm/nmstate/package.nix
+++ b/pkgs/by-name/nm/nmstate/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   rustPlatform,
   libfaketime,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -43,6 +44,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     PREFIX=$out LIBDIR=$out/lib RELEASE=1 SKIP_PYTHON_INSTALL=1 faketime -f "$source_date" make install
   '';
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      # also update the hash for vendorTarball
+      "--custom-dep=vendorTarball"
+    ];
+  };
+
   meta = {
     description = "Nmstate: A Declarative Network API";
     homepage = "https://nmstate.io/";
