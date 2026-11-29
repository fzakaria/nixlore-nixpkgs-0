From: "Kevin Mehall" <km@kevinmehall.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-run: enable haskell version jailbreak to fix build
Date: Sun, 29 Nov 2026 20:40:14 +0000
Message-ID: <595213.patch.392c9a95b1c8@nixpkgs.nixlore.dev>
In-Reply-To: <595213@nixpkgs.nixlore.dev>
References: <595213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595213/commits/392c9a95b1c8fa05c7a8c4ab4894bb01b4b03468
X-GitHub-Login: kevinmehall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-run/nix-run.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ni/nix-run/nix-run.nix b/pkgs/by-name/ni/nix-run/nix-run.nix
index 05f0a91b77a7..7dfee56edd50 100644
--- a/pkgs/by-name/ni/nix-run/nix-run.nix
+++ b/pkgs/by-name/ni/nix-run/nix-run.nix
@@ -20,6 +20,10 @@ mkDerivation rec {
     tag = version;
     hash = "sha256-vnYD3N32H6eEPLis8eNlglXVY+guP5DDKCf2z7CLzwA=";
   };
+
+  # Package requires base >=4.20.2.0 && <4.21, which rejects base 4.21 from GHC 9.12
+  jailbreak = true;
+
   isLibrary = false;
   isExecutable = true;
   libraryToolDepends = [ hpack ];
