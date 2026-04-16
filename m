From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] unfs3: 0.10.0 -> 0.11.0
Date: Thu, 16 Apr 2026 19:30:50 +0000
Message-ID: <510693.patch.4b62eba653ad@nixpkgs.nixlore.dev>
In-Reply-To: <510693@nixpkgs.nixlore.dev>
References: <510693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510693/commits/4b62eba653ade2747d9a946f3e3bd4c771115bc5
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unfs3/package.nix | 18 +++---------------
 1 file changed, 3 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/un/unfs3/package.nix b/pkgs/by-name/un/unfs3/package.nix
index 383acc1623c2..1041a64c53fd 100644
--- a/pkgs/by-name/un/unfs3/package.nix
+++ b/pkgs/by-name/un/unfs3/package.nix
@@ -14,23 +14,15 @@
 
 stdenv.mkDerivation rec {
   pname = "unfs3";
-  version = "0.10.0";
+  version = "0.11.0";
 
   src = fetchFromGitHub {
     owner = "unfs3";
     repo = "unfs3";
     tag = "unfs3-${version}";
-    hash = "sha256-5iAriIutBhwyZVS7AG2fnkrHOI7pNAKfYv062Cy0WXw=";
+    hash = "sha256-0IHpHW9lCPSltfl+VrS25tB9csISvTwCpD1oqwXpBwU=";
   };
 
-  patches = [
-    # Fix implicit declaration warning with GCC 14
-    (fetchpatch2 {
-      url = "https://gitlab.alpinelinux.org/alpine/aports/-/raw/152dc14a65a89f253294cc5b4c96cf0d6658711a/main/unfs3/implicit.patch";
-      hash = "sha256-zrF87fJhc8mDgIs0vsMoqIHYQPtKWn2XMBSePvHOByA=";
-    })
-  ];
-
   nativeBuildInputs = [
     flex
     bison
@@ -70,16 +62,12 @@ stdenv.mkDerivation rec {
       server.
     '';
 
-    # The old http://unfs3.sourceforge.net/ has a <meta>
-    # http-equiv="refresh" pointing here, so we can assume that
-    # whoever controls the old URL approves of the "unfs3" github
-    # account.
     homepage = "https://unfs3.github.io/";
     changelog = "https://raw.githubusercontent.com/unfs3/unfs3/unfs3-${version}/NEWS";
     mainProgram = "unfsd";
 
     license = lib.licenses.bsd3;
     platforms = lib.platforms.unix;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ tbutter ];
   };
 }
