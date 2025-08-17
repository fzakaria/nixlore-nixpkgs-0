From: "Olli Helenius" <liff@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] odin2: use `finalAttrs` instead of `rec`
Date: Sun, 17 Aug 2025 09:05:20 +0000
Message-ID: <434419.patch.70da9f8e7f92@nixpkgs.nixlore.dev>
In-Reply-To: <434419@nixpkgs.nixlore.dev>
References: <434419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434419/commits/70da9f8e7f92102372ad345b648b0bebe8e7720a
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/od/odin2/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/od/odin2/package.nix b/pkgs/by-name/od/odin2/package.nix
index b43d899d8b77..602d7ce38962 100644
--- a/pkgs/by-name/od/odin2/package.nix
+++ b/pkgs/by-name/od/odin2/package.nix
@@ -18,14 +18,14 @@
   nix-update-script,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "odin2";
   version = "2.3.4";
 
   src = fetchFromGitHub {
     owner = "TheWaveWarden";
     repo = "odin2";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
     hash = "sha256-N96Nb7G6hqfh8DyMtHbttl/fRZUkS8f2KfPSqeMAhHY=";
   };
@@ -89,4 +89,4 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ magnetophon ];
     mainProgram = "Odin2";
   };
-}
+})
