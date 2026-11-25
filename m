From: "FraI3mega" <69040313+FraI3mega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lookout: add update script
Date: Wed, 25 Nov 2026 09:25:56 +0000
Message-ID: <592953.patch.8ed481785354@nixpkgs.nixlore.dev>
In-Reply-To: <592953@nixpkgs.nixlore.dev>
References: <592953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592953/commits/8ed481785354468ff4c4db129fd747e7e3a77791
X-GitHub-Login: FraI3mega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/lookout/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/lo/lookout/package.nix b/pkgs/by-name/lo/lookout/package.nix
index 37802f9d6394..74064b778654 100644
--- a/pkgs/by-name/lo/lookout/package.nix
+++ b/pkgs/by-name/lo/lookout/package.nix
@@ -25,6 +25,7 @@
   wayland,
   libglvnd,
   perl,
+  nix-update-script,
 }:
 rustPlatform.buildRustPackage (finalAttrs: rec {
   pname = "lookout";
@@ -114,6 +115,8 @@ rustPlatform.buildRustPackage (finalAttrs: rec {
     install -Dm644 clients/native/assets/app-icon.png $out/share/icons/hicolor/128x128/apps/com.hackclub.lookout.png
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Hack Club time-tracking desktop app that captures periodic screenshots";
     homepage = "https://github.com/hackclub/lookout";
