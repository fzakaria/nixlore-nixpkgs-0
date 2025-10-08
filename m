From: "rafaelrc7" <contact@rafaelrc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gforth: Add updateScript
Date: Wed, 08 Oct 2025 07:00:20 +0000
Message-ID: <449792.patch.beb64abf8450@nixpkgs.nixlore.dev>
In-Reply-To: <449792@nixpkgs.nixlore.dev>
References: <449792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449792/commits/beb64abf845072da35b44ce8e100ce555c72ab65
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gf/gforth/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gf/gforth/package.nix b/pkgs/by-name/gf/gforth/package.nix
index 7ba62baa80f0..81d57c1b3ff6 100644
--- a/pkgs/by-name/gf/gforth/package.nix
+++ b/pkgs/by-name/gf/gforth/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   callPackage,
   autoreconfHook,
+  gitUpdater,
   texinfo,
   libffi,
   writableTmpDirAsHomeHook,
@@ -52,6 +53,8 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p ${lispDir}
   '';
 
+  passthru.updateScript = gitUpdater { };
+
   meta = {
     description = "Forth implementation of the GNU project";
     homepage = "https://www.gnu.org/software/gforth";
