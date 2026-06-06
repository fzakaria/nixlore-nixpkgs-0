From: "IogaMaster" <iogamastercode@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] toluapp: modernize
Date: Sat, 06 Jun 2026 23:22:48 +0000
Message-ID: <528975.patch.0ab15964e4f1@nixpkgs.nixlore.dev>
In-Reply-To: <528975@nixpkgs.nixlore.dev>
References: <528975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528975/commits/0ab15964e4f161add9632b0f28fda120f4c5ff1d
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/toluapp/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/to/toluapp/package.nix b/pkgs/by-name/to/toluapp/package.nix
index 09011b667092..51fe973610c7 100644
--- a/pkgs/by-name/to/toluapp/package.nix
+++ b/pkgs/by-name/to/toluapp/package.nix
@@ -6,14 +6,16 @@
   lua5_1,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   version = "1.0.93";
   pname = "toluapp";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "LuaDist";
     repo = "toluapp";
-    rev = version;
+    tag = finalAttrs.version;
     sha256 = "0zd55bc8smmgk9j4cf0jpibb03lgsvl0knpwhplxbv93mcdnw7s0";
   };
 
@@ -41,4 +43,4 @@ stdenv.mkDerivation rec {
     mainProgram = "tolua++";
     platforms = with lib.platforms; unix;
   };
-}
+})
