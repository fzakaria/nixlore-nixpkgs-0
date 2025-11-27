From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnuastro: fix darwin build
Date: Thu, 27 Nov 2025 12:38:56 +0000
Message-ID: <465588.patch.98be341c0351@nixpkgs.nixlore.dev>
In-Reply-To: <465588@nixpkgs.nixlore.dev>
References: <465588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465588/commits/98be341c0351957fb598e16d5b8c69936b952146
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnuastro/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gn/gnuastro/package.nix b/pkgs/by-name/gn/gnuastro/package.nix
index db5be46f3c32..824deb4449a0 100644
--- a/pkgs/by-name/gn/gnuastro/package.nix
+++ b/pkgs/by-name/gn/gnuastro/package.nix
@@ -39,6 +39,8 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
+  hardeningDisable = lib.optionals stdenv.hostPlatform.isDarwin [ "format" ];
+
   meta = {
     description = "GNU astronomy utilities and library";
     homepage = "https://www.gnu.org/software/gnuastro/";
