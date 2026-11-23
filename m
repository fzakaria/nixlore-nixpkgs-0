From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] aspellDicts: enable structuredAttrs
Date: Mon, 23 Nov 2026 18:02:57 +0000
Message-ID: <592206.patch.c7e2d4eaf60e@nixpkgs.nixlore.dev>
In-Reply-To: <592206@nixpkgs.nixlore.dev>
References: <592206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592206/commits/c7e2d4eaf60e321469eaaee7432c8c0b332dae57
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/aspell/dictionaries.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/aspell/dictionaries.nix b/pkgs/development/libraries/aspell/dictionaries.nix
index b28377f6dac1..2a1aa5381353 100644
--- a/pkgs/development/libraries/aspell/dictionaries.nix
+++ b/pkgs/development/libraries/aspell/dictionaries.nix
@@ -61,7 +61,12 @@ let
 
         configurePlatforms = [ ];
 
-        preBuild = "makeFlagsArray=(dictdir=$out/lib/aspell datadir=$out/lib/aspell)";
+        makeFlags = [
+          "dictdir=$(out)/lib/aspell"
+          "datadir=$(out)/lib/aspell"
+        ];
+
+        __structuredAttrs = true;
 
         meta = {
           description = "Aspell dictionary for ${fullName}";
