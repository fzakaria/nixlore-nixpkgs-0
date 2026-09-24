From: "John Wiegley" <johnw@newartisans.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-annex: fix local bup special remotes with bup 0.34
Date: Thu, 24 Sep 2026 23:41:38 +0000
Message-ID: <566678.patch.ae1d7784c109@nixpkgs.nixlore.dev>
In-Reply-To: <566678@nixpkgs.nixlore.dev>
References: <566678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566678/commits/ae1d7784c109a8ec0617fe03835d8de1dbe244ff
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bup 0.34 only accepts [user@]host:[path] or an ssh:// or bup:// URL for
--remote. git-annex passes every buprepo to bup via -r, so initremote,
copy and get fail with "remote PATH has no colon" for bup special
remotes whose buprepo is a local path, as does the bup remote test in
the check phase.

Pass local-path repositories with bup's global --bup-dir (-d) option
instead, which is long-standing and present in bup 0.33 too. The empty
buprepo (bup's default repository) and host:path remotes still use -r.

Fixes #566500

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../haskell-modules/configuration-common.nix  |  5 +++++
 .../git-annex-bup-0.34-local-repo.patch       | 22 +++++++++++++++++++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/haskell-modules/patches/git-annex-bup-0.34-local-repo.patch

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index c14aa1ebb93f..460cdfc17d66 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -685,6 +685,11 @@ with haskellLib;
         # TODO(@sternenseemann): submit upstreamable patch resolving this
         # (this should be possible by also taking PREFIX into account).
         ./patches/git-annex-no-usr-prefix.patch
+        # bup 0.34 only accepts host:path or ssh:// / bup:// URLs for --remote, so
+        # passing a local-path buprepo via -r fails with "has no colon". Address
+        # local repositories with --bup-dir (-d) instead. Not fixed upstream as of
+        # 10.20260901. https://github.com/NixOS/nixpkgs/issues/566500
+        ./patches/git-annex-bup-0.34-local-repo.patch
       ];
 
       postPatch = ''
diff --git a/pkgs/development/haskell-modules/patches/git-annex-bup-0.34-local-repo.patch b/pkgs/development/haskell-modules/patches/git-annex-bup-0.34-local-repo.patch
new file mode 100644
index 000000000000..ab6f68192162
--- /dev/null
+++ b/pkgs/development/haskell-modules/patches/git-annex-bup-0.34-local-repo.patch
@@ -0,0 +1,22 @@
+diff --git a/Remote/Bup.hs b/Remote/Bup.hs
+--- a/Remote/Bup.hs
++++ b/Remote/Bup.hs
+@@ -146,9 +146,16 @@
+ 
+ 	return (c', u)
+ 
++{- Since bup 0.34, --remote only accepts host:path or a ssh:// or bup://
++ - url, so a local repository is specified with --bup-dir instead,
++ - which older versions of bup also support. An empty buprepo is still
++ - passed as --remote, which makes bup use its default repository. -}
+ bupParams :: String -> BupRepo -> [CommandParam] -> [CommandParam]
+-bupParams command buprepo params = 
+-	Param command : [Param "-r", Param buprepo] ++ params
++bupParams command buprepo params
++	| bupLocal buprepo && not (null buprepo) =
++		Param "-d" : Param buprepo : Param command : params
++	| otherwise =
++		Param command : [Param "-r", Param buprepo] ++ params
+ 
+ bup :: String -> BupRepo -> [CommandParam] -> Annex Bool
+ bup command buprepo params = do
