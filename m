From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] units: fix python shebang patch
Date: Thu, 01 Jan 2026 23:50:56 +0000
Message-ID: <476075.patch.407114201534@nixpkgs.nixlore.dev>
In-Reply-To: <476075@nixpkgs.nixlore.dev>
References: <476075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476075/commits/407114201534569793aad731f9438c25a23ed501
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also move prePatch into postPatch
---
 pkgs/by-name/un/units/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/un/units/package.nix b/pkgs/by-name/un/units/package.nix
index ad44a2e60cda..5dde84b4f2b8 100644
--- a/pkgs/by-name/un/units/package.nix
+++ b/pkgs/by-name/un/units/package.nix
@@ -35,9 +35,9 @@ stdenv.mkDerivation (finalAttrs: {
   # Matches AUR PKGBuild change for unbreaking builds GCC15
   env.NIX_CFLAGS_COMPILE = "-std=gnu17";
 
-  prePatch = lib.optionalString enableCurrenciesUpdater ''
+  postPatch = lib.optionalString enableCurrenciesUpdater ''
     substituteInPlace units_cur \
-      --replace "#!/usr/bin/env python" ${pythonEnv}/bin/python
+      --replace-fail "#!/usr/bin/python" "#!${pythonEnv}/bin/python"
   '';
 
   postInstall = lib.optionalString enableCurrenciesUpdater ''
