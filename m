From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fire: Exclude from nixpkgs-update for now
Date: Wed, 08 Oct 2025 21:25:39 +0000
Message-ID: <450071.patch.9a2098346146@nixpkgs.nixlore.dev>
In-Reply-To: <450071@nixpkgs.nixlore.dev>
References: <450071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450071/commits/9a2098346146f4b7a2d8effd21237a99eec7b781
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fire/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/fi/fire/package.nix b/pkgs/by-name/fi/fire/package.nix
index 4d250aa84026..67ea01bc1c43 100644
--- a/pkgs/by-name/fi/fire/package.nix
+++ b/pkgs/by-name/fi/fire/package.nix
@@ -78,6 +78,9 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "fire";
+  # 1.5.0b is considered a beta release of 1.5.0, but gitUpdater identifies 1.5.0b as the newer version
+  # Sanity checked manually. Drop this once running the updateScript doesn't produce a downgrade.
+  # nixpkgs-update: no auto update
   version = "1.5.0";
 
   src = fetchFromGitHub {
