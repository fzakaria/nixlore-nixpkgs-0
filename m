From: "Allen Liao" <wcliaw610@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] maintainerr: add nixos test to passthru.tests
Date: Sun, 06 Dec 2026 21:13:30 +0000
Message-ID: <598460.patch.66f218063bdf@nixpkgs.nixlore.dev>
In-Reply-To: <598460@nixpkgs.nixlore.dev>
References: <598460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598460/commits/66f218063bdf1310099b6671590cd322c80aa550
X-GitHub-Login: allen-liaoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maintainerr/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ma/maintainerr/package.nix b/pkgs/by-name/ma/maintainerr/package.nix
index 822d406af2fd..0eefc9d620a1 100644
--- a/pkgs/by-name/ma/maintainerr/package.nix
+++ b/pkgs/by-name/ma/maintainerr/package.nix
@@ -11,6 +11,7 @@
   libjpeg,
   librsvg,
   makeWrapper,
+  nixosTests,
   node-gyp,
   nodejs_26,
   pango,
@@ -158,6 +159,7 @@ stdenv.mkDerivation (finalAttrs: {
     updateScript = ./update.sh;
     # alias for nix-update to be able to find and update this attribute
     inherit (finalAttrs) offlineCache;
+    tests.nixos = nixosTests.maintainerr;
     tests.simple =
       runCommand "maintainerr-test"
         {
