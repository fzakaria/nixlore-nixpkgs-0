From: "kemal" <kemal@descript.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] framework-control: add updateScript
Date: Fri, 03 Jul 2026 23:38:18 +0000
Message-ID: <538276.patch.fc8e4620a79f@nixpkgs.nixlore.dev>
In-Reply-To: <538276@nixpkgs.nixlore.dev>
References: <538276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538276/commits/fc8e4620a79fa129b2829d317efde36b17f6280b
X-GitHub-Login: ozturkkl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/framework-control/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/fr/framework-control/package.nix b/pkgs/by-name/fr/framework-control/package.nix
index 37fcf8b1df53..d324064136ff 100644
--- a/pkgs/by-name/fr/framework-control/package.nix
+++ b/pkgs/by-name/fr/framework-control/package.nix
@@ -7,6 +7,7 @@
   fetchNpmDeps,
   makeDesktopItem,
   copyDesktopItems,
+  nix-update-script,
   controlPort ? 30912,
 }:
 
@@ -75,6 +76,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
       $out/share/icons/hicolor/256x256/apps/framework-control.png
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Lightweight control surface for Framework laptops";
     homepage = "https://github.com/ozturkkl/framework-control";
