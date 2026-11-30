From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wavpack: enable strictDeps, __structuredAttrs, modernize
Date: Mon, 30 Nov 2026 15:54:03 +0000
Message-ID: <595632.patch.a694c6a7d3a9@nixpkgs.nixlore.dev>
In-Reply-To: <595632@nixpkgs.nixlore.dev>
References: <595632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595632/commits/a694c6a7d3a98fc836cae65366a9b05a9ec98cd7
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No change in CA hash of the output (when cherry-picked onto master).

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/wa/wavpack/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wa/wavpack/package.nix b/pkgs/by-name/wa/wavpack/package.nix
index b7f85ab9fad8..1e3c14ca028a 100644
--- a/pkgs/by-name/wa/wavpack/package.nix
+++ b/pkgs/by-name/wa/wavpack/package.nix
@@ -5,6 +5,7 @@
   gettext,
   autoreconfHook,
   libiconv,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -22,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "dbry";
     repo = "WavPack";
-    rev = finalAttrs.version;
+    tag = finalAttrs.version;
     hash = "sha256-bG2RGYoJyNX2NObccA3TF1O0Lj/R531hlm/CiNCOCmM=";
   };
 
@@ -33,6 +34,11 @@ stdenv.mkDerivation (finalAttrs: {
     "man"
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   meta = {
     description = "Hybrid audio compression format";
     homepage = "https://www.wavpack.com/";
@@ -40,5 +46,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.bsd3;
     platforms = lib.platforms.unix;
     maintainers = [ ];
+    pkgConfigModules = [ "wavpack" ];
   };
 })
