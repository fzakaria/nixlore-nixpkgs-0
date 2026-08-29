From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] android-image-kitchen: patch cleanup script name
Date: Sat, 29 Aug 2026 11:20:36 +0000
Message-ID: <557670.patch.105125291965@nixpkgs.nixlore.dev>
In-Reply-To: <557670@nixpkgs.nixlore.dev>
References: <557670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557670/commits/1051252919655f881dbda8bb4d711df284fa3a61
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cleanup.sh` does not exist, resulting in an error. Fix it by patching
the script name.

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/an/android-image-kitchen/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/an/android-image-kitchen/package.nix b/pkgs/by-name/an/android-image-kitchen/package.nix
index 147863a1e942..4d3169a311f4 100644
--- a/pkgs/by-name/an/android-image-kitchen/package.nix
+++ b/pkgs/by-name/an/android-image-kitchen/package.nix
@@ -39,6 +39,8 @@ stdenv.mkDerivation {
   postPatch = ''
     substituteInPlace {cleanup,repackimg,unpackimg}.sh \
       --replace-fail "bin=\"\$aik/bin\";" "bin=$out/share"
+    substituteInPlace unpackimg.sh \
+      --replace-fail "cleanup.sh" "aik-cleanup"
   '';
 
   installPhase = ''
