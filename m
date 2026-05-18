From: "Philippe Laflamme" <484152+plaflamme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ustreamer: apply format suggestion
Date: Mon, 18 May 2026 15:18:35 +0000
Message-ID: <521619.patch.69264c54f016@nixpkgs.nixlore.dev>
In-Reply-To: <521619@nixpkgs.nixlore.dev>
References: <521619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521619/commits/69264c54f0167d34e3003434c6425ab8a439aa38
X-GitHub-Login: plaflamme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jacek Galowicz <jacek@galowicz.de>
---
 pkgs/by-name/us/ustreamer/package.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/by-name/us/ustreamer/package.nix b/pkgs/by-name/us/ustreamer/package.nix
index de7f2be8d506..61abe3c6adea 100644
--- a/pkgs/by-name/us/ustreamer/package.nix
+++ b/pkgs/by-name/us/ustreamer/package.nix
@@ -63,12 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     which
   ]
-  ++ lib.optionals withPython (
-    with python3Packages;
-    [
-      python
-    ]
-  );
+  ++ lib.optional withPython python3Packages.python;
 
   makeFlags = [
     "PREFIX=${placeholder "out"}"
