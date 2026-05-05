From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mikmod: 3.2.8 -> 3.2.9
Date: Tue, 05 May 2026 00:23:13 +0000
Message-ID: <516687.patch.3699429b6ba9@nixpkgs.nixlore.dev>
In-Reply-To: <516687@nixpkgs.nixlore.dev>
References: <516687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516687/commits/3699429b6ba9f735a1dd1e7d09d0c43e4c2fae72
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mikmod/package.nix | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/mi/mikmod/package.nix b/pkgs/by-name/mi/mikmod/package.nix
index ba6601a4c452..de06199d996e 100644
--- a/pkgs/by-name/mi/mikmod/package.nix
+++ b/pkgs/by-name/mi/mikmod/package.nix
@@ -9,24 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mikmod";
-  version = "3.2.8";
+  version = "3.2.9";
 
   src = fetchurl {
     url = "mirror://sourceforge/mikmod/mikmod-${finalAttrs.version}.tar.gz";
-    sha256 = "1k54p8pn3jinha0f2i23ad15pf1pamibzcxjrbzjbklpcz1ipc6v";
+    sha256 = "sha256-IUwQqjAZgHoesmsscJWS9j28wAtymFqoak+3rDzYuQE=";
   };
 
-  patches = [
-    # Fix player startup crash due to stack overflow check:
-    #   https://sourceforge.net/p/mikmod/patches/17/
-    (fetchpatch {
-      name = "fortify-source-3.patch";
-      url = "https://sourceforge.net/p/mikmod/patches/17/attachment/0001-mikmod-fix-startup-crash-on-_FROTIFY_SOURCE-3-system.patch";
-      stripLen = 1;
-      hash = "sha256-YtbnLTsW3oYPo4r3fh3DUd3DD5ogWrCNlrDcneY03U0=";
-    })
-  ];
-
   buildInputs = [
     libmikmod
     ncurses
