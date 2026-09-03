From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mkosi: remove extraDeps workaround
Date: Thu, 03 Sep 2026 22:29:36 +0000
Message-ID: <559676.patch.cab808b95922@nixpkgs.nixlore.dev>
In-Reply-To: <559676@nixpkgs.nixlore.dev>
References: <559676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559676/commits/cab808b9592215b686d2e93cff97b9846739c559
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildPythonApplication now supports the finalAttrs pattern, so this is
no longer needed.
---
 pkgs/by-name/mk/mkosi/package.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/by-name/mk/mkosi/package.nix b/pkgs/by-name/mk/mkosi/package.nix
index 11772d2d1914..05d01055d950 100644
--- a/pkgs/by-name/mk/mkosi/package.nix
+++ b/pkgs/by-name/mk/mkosi/package.nix
@@ -19,12 +19,6 @@
   # Optional dependencies
   withQemu ? false,
   qemu,
-
-  # Workaround for supporting providing additional package manager
-  # dependencies in the recursive use in the binary path.
-  # This can / should be removed once the `finalAttrs` pattern is
-  # available for Python packages.
-  extraDeps ? [ ],
 }:
 let
   # For systemd features used by mkosi, see
@@ -51,7 +45,6 @@ let
     systemdForMkosi
     util-linux
   ]
-  ++ extraDeps
   ++ lib.optionals withQemu [
     qemu
   ];
