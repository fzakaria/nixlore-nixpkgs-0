From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] tuigreet: add update script
Date: Tue, 22 Jul 2025 19:14:12 +0000
Message-ID: <427540.patch.d4bc74646acf@nixpkgs.nixlore.dev>
In-Reply-To: <427540@nixpkgs.nixlore.dev>
References: <427540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427540/commits/d4bc74646acffd6c7c42e4c3ea1b0467cc672064
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tuigreet/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/tu/tuigreet/package.nix b/pkgs/by-name/tu/tuigreet/package.nix
index ef5f2320decb..0a42d42e91d9 100644
--- a/pkgs/by-name/tu/tuigreet/package.nix
+++ b/pkgs/by-name/tu/tuigreet/package.nix
@@ -2,9 +2,9 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
-
   installShellFiles,
   scdoc,
+  nix-update-script,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tuigreet";
@@ -29,6 +29,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     installManPage tuigreet.1
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Graphical console greeter for greetd";
     homepage = "https://github.com/apognu/tuigreet";
