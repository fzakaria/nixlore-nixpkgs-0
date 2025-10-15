From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pplatex: fix build with cmake>=4
Date: Wed, 15 Oct 2025 12:11:48 +0000
Message-ID: <452234.patch.50a1fd28a301@nixpkgs.nixlore.dev>
In-Reply-To: <452234@nixpkgs.nixlore.dev>
References: <452234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452234/commits/50a1fd28a301dd7560d778378136d66b1d588ef5
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pp/pplatex/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/pp/pplatex/package.nix b/pkgs/by-name/pp/pplatex/package.nix
index a6380ec920c8..9226ee26543e 100644
--- a/pkgs/by-name/pp/pplatex/package.nix
+++ b/pkgs/by-name/pp/pplatex/package.nix
@@ -22,6 +22,10 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     pkg-config
   ];
+  cmakeFlags = [
+    # https://github.com/NixOS/nixpkgs/issues/445447
+    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5")
+  ];
 
   buildInputs = [
     pcre
