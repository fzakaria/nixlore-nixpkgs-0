From: "Andrea Ciceri" <andrea.ciceri@autistici.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] aptdec: fix build against cmake 4
Date: Wed, 08 Oct 2025 11:05:14 +0000
Message-ID: <449871.patch.64d429f141ac@nixpkgs.nixlore.dev>
In-Reply-To: <449871@nixpkgs.nixlore.dev>
References: <449871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449871/commits/64d429f141ac3c9a62454c48d1543d6e306318fd
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/aptdec/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ap/aptdec/package.nix b/pkgs/by-name/ap/aptdec/package.nix
index ef2ce7375ac8..608774716091 100644
--- a/pkgs/by-name/ap/aptdec/package.nix
+++ b/pkgs/by-name/ap/aptdec/package.nix
@@ -24,11 +24,14 @@ stdenv.mkDerivation rec {
     cmake
     pkg-config
   ];
+
   buildInputs = [
     libpng
     libsndfile
   ];
 
+  cmakeFlags = [ (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.10") ];
+
   meta = with lib; {
     description = "NOAA APT satellite imagery decoding library";
     mainProgram = "aptdec";
