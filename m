From: "Ingolf Wagner" <contact@ingolf-wagner.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] memo: delete
Date: Sat, 10 Jan 2026 09:56:06 +0000
Message-ID: <478682.patch.cd1d40635257@nixpkgs.nixlore.dev>
In-Reply-To: <478682@nixpkgs.nixlore.dev>
References: <478682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478682/commits/cd1d406352578cc463a5725eea4bac83823a8ba2
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a quite old script I don't maintain anymore.
The Repository is achived, and I guess nobody uses this package.
---
 pkgs/by-name/me/memo/package.nix | 60 --------------------------------
 1 file changed, 60 deletions(-)
 delete mode 100644 pkgs/by-name/me/memo/package.nix

diff --git a/pkgs/by-name/me/memo/package.nix b/pkgs/by-name/me/memo/package.nix
deleted file mode 100644
index 57a1028ac01a..000000000000
--- a/pkgs/by-name/me/memo/package.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  fetchFromGitHub,
-  silver-searcher,
-  tree,
-  man,
-  lib,
-  stdenv,
-  git,
-  pandocSupport ? true,
-  pandoc ? null,
-}:
-
-assert pandocSupport -> pandoc != null;
-
-stdenv.mkDerivation rec {
-
-  pname = "memo";
-
-  version = "0.8";
-
-  src = fetchFromGitHub {
-    owner = "mrVanDalo";
-    repo = "memo";
-    rev = version;
-    sha256 = "0azx2bx6y7j0637fg3m8zigcw09zfm2mw9wjfg218sx88cm1wdkp";
-  };
-
-  installPhase =
-    let
-      pandocReplacement =
-        if pandocSupport then "pandoc_cmd=${pandoc}/bin/pandoc" else "#pandoc_cmd=pandoc";
-    in
-    ''
-      mkdir -p $out/{bin,share/man/man1,share/bash-completion/completions,share/zsh/site-functions}
-      substituteInPlace memo \
-        --replace "ack_cmd=ack"       "ack_cmd=${silver-searcher}/bin/ag" \
-        --replace "tree_cmd=tree"     "tree_cmd=${tree}/bin/tree" \
-        --replace "man_cmd=man"       "man_cmd=${man}/bin/man" \
-        --replace "git_cmd=git"       "git_cmd=${git}/bin/git" \
-        --replace "pandoc_cmd=pandoc" "${pandocReplacement}"
-      mv memo $out/bin/
-      mv doc/memo.1 $out/share/man/man1/memo.1
-      mv completion/bash/memo.sh $out/share/bash-completion/completions/memo.sh
-      mv completion/zsh/_memo    $out/share/zsh/site-functions/_memo
-    '';
-
-  meta = {
-    description = "Simple tool written in bash to memorize stuff";
-    longDescription = ''
-      A simple tool written in bash to memorize stuff.
-      Memo organizes is structured through topics which are folders in ~/memo.
-    '';
-    homepage = "http://palovandalo.com/memo/";
-    downloadPage = "https://github.com/mrVanDalo/memo/releases";
-    license = lib.licenses.gpl3;
-    maintainers = [ lib.maintainers.mrVanDalo ];
-    platforms = lib.platforms.all;
-    mainProgram = "memo";
-  };
-}
