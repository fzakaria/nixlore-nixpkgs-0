From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] genemichaels: add updateScript
Date: Sun, 26 Oct 2025 17:37:55 +0000
Message-ID: <455944.patch.1ed025fe46f6@nixpkgs.nixlore.dev>
In-Reply-To: <455944@nixpkgs.nixlore.dev>
References: <455944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455944/commits/1ed025fe46f6618d49d1c6f7bb79bdd3db17d817
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/genemichaels/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ge/genemichaels/package.nix b/pkgs/by-name/ge/genemichaels/package.nix
index 63b1d44e0846..5759076c2bd5 100644
--- a/pkgs/by-name/ge/genemichaels/package.nix
+++ b/pkgs/by-name/ge/genemichaels/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchCrate,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -15,6 +16,8 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-SVJ3vXa2yNhdayUsYNpXSqLrMzi4JzjKuh0VTteIOLs=";
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Even formats macros";
     homepage = "https://github.com/andrewbaxter/genemichaels";
