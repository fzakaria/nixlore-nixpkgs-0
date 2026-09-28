From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] git: drop dead grep substitution in git-sh-setup
Date: Mon, 28 Sep 2026 17:43:35 +0000
Message-ID: <567961.patch.cb5c593cb315@nixpkgs.nixlore.dev>
In-Reply-To: <567961@nixpkgs.nixlore.dev>
References: <567961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567961/commits/cb5c593cb315102ed752010f8f758850c69e9e6c
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

git-sh-setup no longer calls grep or egrep, so this substitution has
been matching nothing and only produced warnings:

    WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}.
    WARNING: pattern \ grep doesn't match anything in file '.../git-sh-setup'
    WARNING: pattern \ egrep doesn't match anything in file '.../git-sh-setup'

The perl rewrite that follows still points any grep in git-sh-setup and
the other shell scripts at gnugrep.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/gi/git/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
index ab02064a75ec..07dbbf0eac31 100644
--- a/pkgs/by-name/gi/git/package.nix
+++ b/pkgs/by-name/gi/git/package.nix
@@ -348,11 +348,6 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p $out/share/bash-completion/completions
     ln -s $out/share/git/contrib/completion/git-prompt.sh $out/share/bash-completion/completions/
 
-    # grep is a runtime dependency, need to patch so that it's found
-    substituteInPlace $out/libexec/git-core/git-sh-setup \
-        --replace ' grep' ' ${gnugrep}/bin/grep' \
-        --replace ' egrep' ' ${gnugrep}/bin/egrep'
-
     # Fix references to the perl, sed, awk and various coreutil binaries used by
     # shell scripts that git calls (e.g. filter-branch)
     SCRIPT="$(cat <<'EOS'
