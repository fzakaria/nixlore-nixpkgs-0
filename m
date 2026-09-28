From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] git: patch script shebangs with non-interactive bash
Date: Mon, 28 Sep 2026 17:43:37 +0000
Message-ID: <567961.patch.e16be867c8fc@nixpkgs.nixlore.dev>
In-Reply-To: <567961@nixpkgs.nixlore.dev>
References: <567961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567961/commits/e16be867c8fc1ee42be821ab073aec632b34051b
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`bash` has been in buildInputs since e7dbe3bd2017 (git: fix build with
strictDeps, 2021-10-23), so that patchShebangs has a host bash to point
installed scripts at.  Since `bash` became bash-interactive by default,
that has meant the contrib scripts under share/git (git-jump,
rerere-train.sh, the git-shell-commands examples, and a few contrib
test scripts) reference bash-interactive, pulling it, readline and
ncurses into git's runtime closure alongside the non-interactive bash
that SHELL_PATH already uses.

None of these scripts need an interactive shell, so use
runtimeShellPackage, the same bash as SHELL_PATH.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/gi/git/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
index 04e39d85fc93..ce3aa311effa 100644
--- a/pkgs/by-name/gi/git/package.nix
+++ b/pkgs/by-name/gi/git/package.nix
@@ -16,7 +16,6 @@
   coreutils, # needed at runtime by git-filter-branch etc
   openssh,
   pcre2,
-  bash,
   asciidoc,
   texinfo,
   xmlto,
@@ -182,7 +181,8 @@ stdenv.mkDerivation (finalAttrs: {
     zlib-ng
     expat
     (if stdenv.hostPlatform.isFreeBSD then libiconvReal else libiconv)
-    bash
+    # For patchShebangs on the installed scripts.
+    runtimeShellPackage
   ]
   ++ lib.optionals perlSupport [ perlPackages.perl ]
   ++ lib.optionals guiSupport [
