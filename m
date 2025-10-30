From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] stardust-xr-atmosphere: 0-unstable-2024-08-22 -> 0.51.1
Date: Thu, 30 Oct 2025 15:52:39 +0000
Message-ID: <457027.patch.148b37d4b417@nixpkgs.nixlore.dev>
In-Reply-To: <457027@nixpkgs.nixlore.dev>
References: <457027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457027/commits/148b37d4b417d16c1c0b6f5b0ea1a5c0fd0bab66
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../st/stardust-xr-atmosphere/package.nix       | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/st/stardust-xr-atmosphere/package.nix b/pkgs/by-name/st/stardust-xr-atmosphere/package.nix
index fc8ae688c16c..692e83a85559 100644
--- a/pkgs/by-name/st/stardust-xr-atmosphere/package.nix
+++ b/pkgs/by-name/st/stardust-xr-atmosphere/package.nix
@@ -7,18 +7,23 @@
   nix-update-script,
 }:
 
-rustPlatform.buildRustPackage {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "stardust-xr-atmosphere";
-  version = "0-unstable-2024-08-22";
+  version = "0.51.1";
 
   src = fetchFromGitHub {
     owner = "stardustxr";
     repo = "atmosphere";
-    rev = "0c8bfb91e8ca32a4895f858067334ed265517309";
-    hash = "sha256-pk1+kkPV6fx+7Xz9hKFFVw402iztcvNC31zVCc3hfTY=";
+    tag = finalAttrs.version;
+    hash = "sha256-FH9Y+p17bGczRhLEfxVqc1peg9Aubw1pu7QOYb6RWvc=";
   };
 
-  cargoHash = "sha256-eQjRbavmUW2iw0OEC/DPk2FflTc4QCn0K/c4Og+sGW4=";
+  cargoHash = "sha256-TVAm6BdIAE+gxWkpEUqF3R99UKhIGGSZK9qQ7urR7Uc=";
+
+  postInstall = ''
+    mkdir -p $out/share/atmosphere
+    cp -r default_envs $out/share/atmosphere
+  '';
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -40,4 +45,4 @@ rustPlatform.buildRustPackage {
     teams = with lib.teams; [ stardust-xr ];
     platforms = lib.platforms.unix;
   };
-}
+})
