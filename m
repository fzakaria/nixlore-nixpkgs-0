From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gengetopt: enable parallel builds
Date: Fri, 27 Nov 2026 18:19:57 +0000
Message-ID: <594290.patch.ff8b3eeb41b3@nixpkgs.nixlore.dev>
In-Reply-To: <594290@nixpkgs.nixlore.dev>
References: <594290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594290/commits/ff8b3eeb41b3d33e52d09a3dc5538605d3cbbfca
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gengetopt/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ge/gengetopt/package.nix b/pkgs/by-name/ge/gengetopt/package.nix
index c8c2fd52839b..4746fb3d02cf 100644
--- a/pkgs/by-name/ge/gengetopt/package.nix
+++ b/pkgs/by-name/ge/gengetopt/package.nix
@@ -21,8 +21,10 @@ stdenv.mkDerivation (finalAttrs: {
     rm tests/test_conf_parser_save.sh
   '';
 
+  enableParallelBuilding = true;
   # test suite is not thread safe
-  enableParallelBuilding = false;
+  enableParallelChecking = false;
+  enableParallelInstalling = false;
 
   nativeBuildInputs = [
     texinfo
