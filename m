From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 61/63] pop-launcher: migrate to `finalAttrs`
Date: Sun, 07 Sep 2025 14:19:52 +0000
Message-ID: <440950.patch.9f62aa538ede@nixpkgs.nixlore.dev>
In-Reply-To: <440950@nixpkgs.nixlore.dev>
References: <440950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440950/commits/9f62aa538edeea0122a7ed90c4506339b3f1e3b7
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pop-launcher/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/po/pop-launcher/package.nix b/pkgs/by-name/po/pop-launcher/package.nix
index 6ea6295bd54a..e629efa12ec3 100644
--- a/pkgs/by-name/po/pop-launcher/package.nix
+++ b/pkgs/by-name/po/pop-launcher/package.nix
@@ -10,14 +10,14 @@
   libxkbcommon,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pop-launcher";
   version = "1.2.6";
 
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = "launcher";
-    rev = version;
+    rev = finalAttrs.version;
     hash = "sha256-4wPspv5bpqoG45uUkrtxJTvdbmFkpWv8QBZxsPbGu/M=";
   };
 
@@ -75,4 +75,4 @@ rustPlatform.buildRustPackage rec {
     mainProgram = "pop-launcher";
     teams = [ lib.teams.cosmic ];
   };
-}
+})
