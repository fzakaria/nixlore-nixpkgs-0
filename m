From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] units: remove prePatch
Date: Fri, 02 Jan 2026 15:30:22 +0000
Message-ID: <476259.patch.64faef22a4cb@nixpkgs.nixlore.dev>
In-Reply-To: <476259@nixpkgs.nixlore.dev>
References: <476259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476259/commits/64faef22a4cb42b3b65c1cd3a7c50d2af99b3103
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having the correct Python env in `buildInputs` is sufficient for the
shebang to be replaced
---
 pkgs/by-name/un/units/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/un/units/package.nix b/pkgs/by-name/un/units/package.nix
index 6cdc6a276af6..9a7531653479 100644
--- a/pkgs/by-name/un/units/package.nix
+++ b/pkgs/by-name/un/units/package.nix
@@ -37,11 +37,6 @@ stdenv.mkDerivation (finalAttrs: {
     pythonEnv
   ];
 
-  prePatch = lib.optionalString enableCurrenciesUpdater ''
-    substituteInPlace units_cur \
-      --replace "#!/usr/bin/env python" ${pythonEnv}/bin/python
-  '';
-
   postInstall = lib.optionalString enableCurrenciesUpdater ''
     cp units_cur ${placeholder "out"}/bin/
   '';
