From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] texlivePackages.git-latexdiff: inherit top-level attribute
Date: Thu, 20 Nov 2025 06:44:32 +0000
Message-ID: <463389.patch.c10f03f52bf1@nixpkgs.nixlore.dev>
In-Reply-To: <463389@nixpkgs.nixlore.dev>
References: <463389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463389/commits/c10f03f52bf1207a10047eac13ccfbf39f1ac3f2
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tex/texlive/default.nix         | 2 ++
 pkgs/tools/typesetting/tex/texlive/tlpdb-overrides.nix | 7 +++++++
 2 files changed, 9 insertions(+)

diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
index 94bd06efacaa..155c2c801983 100644
--- a/pkgs/tools/typesetting/tex/texlive/default.nix
+++ b/pkgs/tools/typesetting/tex/texlive/default.nix
@@ -14,6 +14,7 @@
   buildEnv,
   callPackage,
   ghostscript_headless,
+  git-latexdiff,
   harfbuzz,
   makeWrapper,
   installShellFiles,
@@ -79,6 +80,7 @@ let
           gawk
           getopt
           ghostscript_headless
+          git-latexdiff
           gnugrep
           gnumake
           gnupg
diff --git a/pkgs/tools/typesetting/tex/texlive/tlpdb-overrides.nix b/pkgs/tools/typesetting/tex/texlive/tlpdb-overrides.nix
index 489fc23c05eb..df72bce8ffc1 100644
--- a/pkgs/tools/typesetting/tex/texlive/tlpdb-overrides.nix
+++ b/pkgs/tools/typesetting/tex/texlive/tlpdb-overrides.nix
@@ -12,6 +12,7 @@
   gawk,
   getopt,
   ghostscript_headless,
+  git-latexdiff,
   gnugrep,
   gnumake,
   gnupg,
@@ -545,6 +546,12 @@ lib.recursiveUpdate orig rec {
     fi
   '';
 
+  # Use top-level git-latexdiff's version and src. NOTE that this derivation is
+  # still different from top-level's `git-latexdiff`, due to __structuredAttrs
+  # enabled unconditionally. Still though this derivation produces a funcitonal
+  # binary.
+  inherit git-latexdiff;
+
   # RISC-V: https://github.com/LuaJIT/LuaJIT/issues/628
   luajittex.binfiles = lib.optionals (lib.meta.availableOn stdenv.hostPlatform luajit) orig.luajittex.binfiles;
 
