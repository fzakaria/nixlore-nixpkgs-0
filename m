From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] composefs: actually pass list to lib.optionals
Date: Sat, 08 Aug 2026 02:12:13 +0000
Message-ID: <550369.patch.02a3fb41b96a@nixpkgs.nixlore.dev>
In-Reply-To: <550369@nixpkgs.nixlore.dev>
References: <550369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550369/commits/02a3fb41b96ae6b2ede98fcf4d10821e86db6a4d
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/composefs/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/composefs/package.nix b/pkgs/by-name/co/composefs/package.nix
index e83296962053..27f7a590d112 100644
--- a/pkgs/by-name/co/composefs/package.nix
+++ b/pkgs/by-name/co/composefs/package.nix
@@ -88,7 +88,7 @@ stdenv.mkDerivation (finalAttrs: {
     fsverity-utils
   ];
 
-  mesonCheckFlags = lib.optionals enableValgrindCheck "--setup=valgrind";
+  mesonCheckFlags = lib.optionals enableValgrindCheck [ "--setup=valgrind" ];
 
   preCheck = ''
     patchShebangs --build ../tests/*dir ../tests/*.sh
