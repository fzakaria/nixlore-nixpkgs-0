From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] chawan: remove mancha patch
Date: Sun, 23 Nov 2025 12:45:43 +0000
Message-ID: <464253.patch.803f48bb46df@nixpkgs.nixlore.dev>
In-Reply-To: <464253@nixpkgs.nixlore.dev>
References: <464253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464253/commits/803f48bb46df27c2930039c1dea55e05c4e75187
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: bptato <nincsnevem662@gmail.com>
---
 pkgs/by-name/ch/chawan/mancha-augment-path.diff | 13 -------------
 pkgs/by-name/ch/chawan/package.nix              |  9 ---------
 2 files changed, 22 deletions(-)
 delete mode 100644 pkgs/by-name/ch/chawan/mancha-augment-path.diff

diff --git a/pkgs/by-name/ch/chawan/mancha-augment-path.diff b/pkgs/by-name/ch/chawan/mancha-augment-path.diff
deleted file mode 100644
index 55c1534ef492..000000000000
--- a/pkgs/by-name/ch/chawan/mancha-augment-path.diff
+++ /dev/null
@@ -1,13 +0,0 @@
-Add the -m option to man's command line to augment the list of paths searched by man.
-The required -m option is only available in the mandoc implementation.
---- a/adapter/protocol/man.nim
-+++ b/adapter/protocol/man.nim
-@@ -290,7 +290,7 @@ proc myOpen(cmd: string): Opt[tuple[ofile, efile: AChaFile]] =
- proc doMan(man, keyword, section: string) =
-   let sectionOpt = if section == "": "" else: ' ' & quoteShellPosix(section)
-   let cmd = "MANCOLOR=1 GROFF_NO_SGR=1 MAN_KEEP_FORMATTING=1 " &
--    man & sectionOpt & ' ' & quoteShellPosix(keyword)
-+    man & sectionOpt & " -m @out@ " & quoteShellPosix(keyword)
-   let (ofile, efile) = myOpen(cmd).orDie(ceInternalError, "failed to run man")
-   var manword = keyword
-   if section != "":
diff --git a/pkgs/by-name/ch/chawan/package.nix b/pkgs/by-name/ch/chawan/package.nix
index 3485ec03a0c3..a4348ecf616e 100644
--- a/pkgs/by-name/ch/chawan/package.nix
+++ b/pkgs/by-name/ch/chawan/package.nix
@@ -26,15 +26,6 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-y1z1MlwbKGpvtgt4OZtfvxvsOSE6RhnsWUeaRvu7etU=";
   };
 
-  patches = [ ./mancha-augment-path.diff ];
-
-  # Include chawan's man pages in mancha's search path
-  postPatch = ''
-    # As we need the $out reference, we can't use `replaceVars` here.
-    substituteInPlace adapter/protocol/man.nim \
-      --replace-fail '@out@' "$out"
-  '';
-
   env.NIX_CFLAGS_COMPILE = toString (
     lib.optional stdenv.cc.isClang "-Wno-error=implicit-function-declaration"
   );
