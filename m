From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] units: remove python from buildInputs
Date: Thu, 01 Jan 2026 23:50:55 +0000
Message-ID: <476075.patch.a3357d7df4e2@nixpkgs.nixlore.dev>
In-Reply-To: <476075@nixpkgs.nixlore.dev>
References: <476075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476075/commits/a3357d7df4e2425d4e7d919f9ba4e16a4fe63089
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Get passed correctly as-is via postPatch
---
 pkgs/by-name/un/units/package.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/by-name/un/units/package.nix b/pkgs/by-name/un/units/package.nix
index 3a0699447c43..ad44a2e60cda 100644
--- a/pkgs/by-name/un/units/package.nix
+++ b/pkgs/by-name/un/units/package.nix
@@ -30,12 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ bison ];
 
-  buildInputs = [
-    readline
-  ]
-  ++ lib.optionals enableCurrenciesUpdater [
-    pythonEnv
-  ];
+  buildInputs = [ readline ];
 
   # Matches AUR PKGBuild change for unbreaking builds GCC15
   env.NIX_CFLAGS_COMPILE = "-std=gnu17";
