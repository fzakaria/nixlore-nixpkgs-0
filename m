From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] gnatPackages.gnatcoll-core: remove redundant gnat 12 patch
Date: Wed, 27 May 2026 09:28:06 +0000
Message-ID: <524753.patch.70d7ddf85a04@nixpkgs.nixlore.dev>
In-Reply-To: <524753@nixpkgs.nixlore.dev>
References: <524753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524753/commits/70d7ddf85a04148cd112f19def63e15c0a6a0cfa
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't ship gnat 12 anymore.

(cherry picked from commit a261d6ec3c79cf291e8d78c9eef0efed92b5ab14)
---
 pkgs/development/ada-modules/gnatcoll/core.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/ada-modules/gnatcoll/core.nix b/pkgs/development/ada-modules/gnatcoll/core.nix
index 90a1fb025365..e60230332945 100644
--- a/pkgs/development/ada-modules/gnatcoll/core.nix
+++ b/pkgs/development/ada-modules/gnatcoll/core.nix
@@ -30,12 +30,6 @@ stdenv.mkDerivation rec {
   };
 
   patches = [
-    # Fix compilation with GNAT 12 https://github.com/AdaCore/gnatcoll-core/issues/88
-    (fetchpatch2 {
-      name = "gnatcoll-core-gnat-12.patch";
-      url = "https://github.com/AdaCore/gnatcoll-core/commit/515db1c9f1eea8095f2d9ff9570159a78c981ec6.patch";
-      sha256 = "1ghnkhp5fncb7qcmf59kyqvy0sd0pzf1phnr2z7b4ljwlkbmcp36";
-    })
     # Fix compilation with GNAT 16
     (fetchpatch2 {
       name = "gnatcoll-core-gnat-16.patch";
