From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] chawan: 0.2.2 -> 0.3.0
Date: Sun, 23 Nov 2025 12:45:42 +0000
Message-ID: <464253.patch.9452a29d2347@nixpkgs.nixlore.dev>
In-Reply-To: <464253@nixpkgs.nixlore.dev>
References: <464253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464253/commits/9452a29d2347a6700d33fae8fe952178c90c6aed
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://git.sr.ht/~bptato/chawan/tree/v0.3.0/item/NEWS#L1-92
---
 pkgs/by-name/ch/chawan/mancha-augment-path.diff | 8 ++++----
 pkgs/by-name/ch/chawan/package.nix              | 6 +++---
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ch/chawan/mancha-augment-path.diff b/pkgs/by-name/ch/chawan/mancha-augment-path.diff
index 5a1be54fdfa3..55c1534ef492 100644
--- a/pkgs/by-name/ch/chawan/mancha-augment-path.diff
+++ b/pkgs/by-name/ch/chawan/mancha-augment-path.diff
@@ -2,12 +2,12 @@ Add the -m option to man's command line to augment the list of paths searched by
 The required -m option is only available in the mandoc implementation.
 --- a/adapter/protocol/man.nim
 +++ b/adapter/protocol/man.nim
-@@ -264,7 +264,7 @@ proc myOpen(cmd: string): tuple[ofile, efile: File] =
- 
+@@ -290,7 +290,7 @@ proc myOpen(cmd: string): Opt[tuple[ofile, efile: AChaFile]] =
  proc doMan(man, keyword, section: string) =
    let sectionOpt = if section == "": "" else: ' ' & quoteShellPosix(section)
    let cmd = "MANCOLOR=1 GROFF_NO_SGR=1 MAN_KEEP_FORMATTING=1 " &
 -    man & sectionOpt & ' ' & quoteShellPosix(keyword)
 +    man & sectionOpt & " -m @out@ " & quoteShellPosix(keyword)
-   let (ofile, efile) = myOpen(cmd)
-   if ofile == nil:
+   let (ofile, efile) = myOpen(cmd).orDie(ceInternalError, "failed to run man")
+   var manword = keyword
+   if section != "":
diff --git a/pkgs/by-name/ch/chawan/package.nix b/pkgs/by-name/ch/chawan/package.nix
index a1ea2d0cbc56..3485ec03a0c3 100644
--- a/pkgs/by-name/ch/chawan/package.nix
+++ b/pkgs/by-name/ch/chawan/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "chawan";
-  version = "0.2.2";
+  version = "0.3.0";
 
   src = fetchFromSourcehut {
     owner = "~bptato";
     repo = "chawan";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-pUwwqFvTtLAGFQG62W90hEH+yPN+ifa5BDRYNh/Jupg=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-y1z1MlwbKGpvtgt4OZtfvxvsOSE6RhnsWUeaRvu7etU=";
   };
 
   patches = [ ./mancha-augment-path.diff ];
