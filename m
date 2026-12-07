From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] styluslabs-write: src: remove .git also for submodules
Date: Mon, 07 Dec 2026 02:00:10 +0000
Message-ID: <598551.patch.06d2aca59585@nixpkgs.nixlore.dev>
In-Reply-To: <598551@nixpkgs.nixlore.dev>
References: <598551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598551/commits/06d2aca5958562ab77a848400876c1dd077c1918
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/styluslabs-write/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/styluslabs-write/package.nix b/pkgs/by-name/st/styluslabs-write/package.nix
index 359b97346eba..d5bcfbdef7e7 100644
--- a/pkgs/by-name/st/styluslabs-write/package.nix
+++ b/pkgs/by-name/st/styluslabs-write/package.nix
@@ -20,13 +20,13 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "styluslabs";
     repo = "Write";
     rev = "0924f8fb7b9b211b7309b8324e1aef2950df1c6a";
-    hash = "sha256-aSgBcNRFGSoZlKCAX/uHvByPIkiXYKmBGR4j0k+eabs=";
+    hash = "sha256-m0Z4UI5J2ZOLx/VP/mjbVL4iJNOmHBOTdxi6PkwYo9I=";
     fetchSubmodules = true;
     deepClone = true;
     postFetch = ''
       git --git-dir=$out/.git rev-parse --short HEAD > $out/GITREV
       git --git-dir=$out/.git rev-list --count HEAD > $out/GITCOUNT
-      rm -rf $out/.git
+      find "$out" -name .git -prune -exec rm -rf {} \+
     '';
   };
 
