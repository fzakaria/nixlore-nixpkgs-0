From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] knot-resolver-manager_6: inherit patches from knot-resolver-6
Date: Wed, 07 Oct 2026 06:52:08 +0000
Message-ID: <571196.patch.db1db89e24c9@nixpkgs.nixlore.dev>
In-Reply-To: <571196@nixpkgs.nixlore.dev>
References: <571196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571196/commits/db1db89e24c97362ccff679cfb273be7ed201edf
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe it will be cleaner this way over long term.

(cherry picked from commit 467bfde22b111ac08ca33997ba71e373a510f5e6)
---
 pkgs/by-name/kn/knot-resolver-manager_6/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/kn/knot-resolver-manager_6/package.nix b/pkgs/by-name/kn/knot-resolver-manager_6/package.nix
index 253ba8814bc6..84a2a83ab094 100644
--- a/pkgs/by-name/kn/knot-resolver-manager_6/package.nix
+++ b/pkgs/by-name/kn/knot-resolver-manager_6/package.nix
@@ -13,7 +13,7 @@ python3Packages.buildPythonPackage {
   inherit (kresd) version src;
   pyproject = true;
 
-  patches = [
+  patches = (kresd.patches or [ ]) ++ [
     # Rewrap the two supervisor's binaries, so that they obtain access to python modules
     # defined in the manager.  Those are then used as extensions of supervisord.
     # Manager needs this fixed bin/supervisord on its $PATH.
