From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-prefetch-scripts: migrate to by-name
Date: Fri, 05 Dec 2025 01:45:46 +0000
Message-ID: <467970.patch.c727b0f381e5@nixpkgs.nixlore.dev>
In-Reply-To: <467970@nixpkgs.nixlore.dev>
References: <467970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467970/commits/c727b0f381e5d98ca2b321418fd3ff96d5745055
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ni/nix-prefetch-bzr/nix-prefetch-bzr.sh   |  74 +++
 pkgs/by-name/ni/nix-prefetch-bzr/package.nix  |  39 ++
 .../ni/nix-prefetch-cvs/nix-prefetch-cvs.sh   |  80 +++
 pkgs/by-name/ni/nix-prefetch-cvs/package.nix  |  39 ++
 .../nix-prefetch-darcs/nix-prefetch-darcs.sh  | 185 ++++++
 .../by-name/ni/nix-prefetch-darcs/package.nix |  45 ++
 .../ni/nix-prefetch-git/nix-prefetch-git.sh   | 545 ++++++++++++++++++
 pkgs/by-name/ni/nix-prefetch-git/package.nix  |  45 ++
 .../ni/nix-prefetch-hg/nix-prefetch-hg.sh     |  84 +++
 pkgs/by-name/ni/nix-prefetch-hg/package.nix   |  39 ++
 .../nix-prefetch-pijul/nix-prefetch-pijul.sh  | 146 +++++
 .../by-name/ni/nix-prefetch-pijul/package.nix |  45 ++
 .../ni/nix-prefetch-scripts/package.nix       |  30 +
 .../ni/nix-prefetch-svn/nix-prefetch-svn.sh   |  79 +++
 pkgs/by-name/ni/nix-prefetch-svn/package.nix  |  39 ++
 .../nix-prefetch-scripts/default.nix          | 112 ----
 pkgs/top-level/all-packages.nix               |  11 -
 17 files changed, 1514 insertions(+), 123 deletions(-)
 create mode 100755 pkgs/by-name/ni/nix-prefetch-bzr/nix-prefetch-bzr.sh
 create mode 100644 pkgs/by-name/ni/nix-prefetch-bzr/package.nix
 create mode 100755 pkgs/by-name/ni/nix-prefetch-cvs/nix-prefetch-cvs.sh
 create mode 100644 pkgs/by-name/ni/nix-prefetch-cvs/package.nix
 create mode 100644 pkgs/by-name/ni/nix-prefetch-darcs/nix-prefetch-darcs.sh
 create mode 100644 pkgs/by-name/ni/nix-prefetch-darcs/package.nix
 create mode 100755 pkgs/by-name/ni/nix-prefetch-git/nix-prefetch-git.sh
 create mode 100644 pkgs/by-name/ni/nix-prefetch-git/package.nix
 create mode 100755 pkgs/by-name/ni/nix-prefetch-hg/nix-prefetch-hg.sh
 create mode 100644 pkgs/by-name/ni/nix-prefetch-hg/package.nix
 create mode 100644 pkgs/by-name/ni/nix-prefetch-pijul/nix-prefetch-pijul.sh
 create mode 100644 pkgs/by-name/ni/nix-prefetch-pijul/package.nix
 create mode 100644 pkgs/by-name/ni/nix-prefetch-scripts/package.nix
 create mode 100755 pkgs/by-name/ni/nix-prefetch-svn/nix-prefetch-svn.sh
 create mode 100644 pkgs/by-name/ni/nix-prefetch-svn/package.nix
 delete mode 100644 pkgs/tools/package-management/nix-prefetch-scripts/default.nix

diff --git a/pkgs/by-name/ni/nix-prefetch-bzr/nix-prefetch-bzr.sh b/pkgs/by-name/ni/nix-prefetch-bzr/nix-prefetch-bzr.sh
new file mode 100755
index 000000000000..e99a9d040f87
--- /dev/null
+++ b/pkgs/by-name/ni/nix-prefetch-bzr/nix-prefetch-bzr.sh
@@ -0,0 +1,74 @@
+#!/usr/bin/env bash
+set -euo pipefail
+
+url=$1
+rev=$2
+expHash=$3
+
+hashType=${NIX_HASH_ALGO:-sha256}
+if test -z "${hashFormat:-}"; then
+    hashFormat=--sri
+fi
+
+if test -z "$url"; then
+    echo "syntax: nix-prefetch-bzr URL [REVISION [EXPECTED-HASH]]" >&2
+    exit 1
+fi
+
+revarg="-r $rev"
+test -n "$rev" || revarg=""
+
+repoName=$(echo $url | sed '
+  s,.*/\([^/]\+\)/trunk/*$,\1,;t
+  s,.*/\([^/]\+\)/branches/\([^/]\+\)/*$,\1-\2,;t
+  s,.*/\([^/]\+\)/tags/\([^/]\+\)/*$,\1-\2,;t
+  s,.*/\([^/]\+\)/*$,\1,;t
+')
+dstFile="bzr-export"
+
+# If the hash was given, a file with that hash may already be in the
+# store.
+if test -n "$expHash"; then
+    finalPath=$(nix-store --print-fixed-path --recursive "$hashType" "$expHash" $dstFile)
+    if ! nix-store --check-validity "$finalPath" 2> /dev/null; then
+        finalPath=
+    fi
+    hash=$expHash
+fi
+
+
+# If we don't know the hash or a path with that hash doesn't exist,
+# download the file and add it to the store.
+if test -z "$finalPath"; then
+    # nix>=2.20 rejects adding symlinked paths to the store, so use realpath
+    # to resolve to a physical path. https://github.com/NixOS/nix/issues/11941
+    tmpPath="$(realpath "$(mktemp -d --tmpdir bzr-checkout-tmp-XXXXXXXX)")"
+    trap "rm -rf \"$tmpPath\"" EXIT
+
+    tmpFile="$tmpPath/$dstFile"
+
+    # Perform the checkout.
+    bzr -Ossl.cert_reqs=none export $revarg --format=dir "$tmpFile" "$url"
+
+    echo "bzr revision is $(bzr revno $revarg "$url")"
+
+    # Compute the hash.
+    hash=$(nix-hash --type $hashType ${hashFormat:---sri} $tmpFile)
+    if ! test -n "${QUIET:-}"; then echo "hash is $hash" >&2; fi
+
+    # Add the downloaded file to the Nix store.
+    finalPath=$(nix-store --add-fixed --recursive "$hashType" $tmpFile)
+
+    if test -n "$expHash" -a "$expHash" != "$hash"; then
+        echo "hash mismatch for URL \`$url'"
+        exit 1
+    fi
+fi
+
+if ! test -n "${QUIET:-}"; then echo "path is $finalPath" >&2; fi
+
+echo $hash
+
+if test -n "${PRINT_PATH:-}"; then
+    echo $finalPath
+fi
diff --git a/pkgs/by-name/ni/nix-prefetch-bzr/package.nix b/pkgs/by-name/ni/nix-prefetch-bzr/package.nix
new file mode 100644
index 000000000000..d998d50da33b
--- /dev/null
+++ b/pkgs/by-name/ni/nix-prefetch-bzr/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  makeWrapper,
+  bash,
+  coreutils,
+  gnused,
+  breezy,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nix-prefetch-bzr";
+  version = "1.0.0";
+
+  strictDeps = true;
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ bash ];
+
+  dontUnpack = true;
+
+  installPhase = ''
+    install -vD ${./nix-prefetch-bzr.sh} $out/bin/$pname;
+    wrapProgram $out/bin/$pname --prefix PATH : ${
+      lib.makeBinPath [
+        breezy
+        coreutils
+        gnused
+      ]
+    } --set HOME /homeless-shelter
+  '';
+
+  preferLocalBuild = true;
+
+  meta = {
+    description = "Script used to obtain source hashes for fetchbzr";
+    maintainers = with lib.maintainers; [ bennofs ];
+    platforms = lib.platforms.unix;
+    mainProgram = "nix-prefetch-bzr";
+  };
+})
diff --git a/pkgs/by-name/ni/nix-prefetch-cvs/nix-prefetch-cvs.sh b/pkgs/by-name/ni/nix-prefetch-cvs/nix-prefetch-cvs.sh
new file mode 100755
index 000000000000..257e273c0264
--- /dev/null
+++ b/pkgs/by-name/ni/nix-prefetch-cvs/nix-prefetch-cvs.sh
@@ -0,0 +1,80 @@
+#!/usr/bin/env bash
+set -euo pipefail
+
+cvsRoot=$1
+module=$2
+tag=$3
+expHash=$4
+
+hashType=${NIX_HASH_ALGO:-sha256}
+
+if test -z "$cvsRoot"; then
+    echo "syntax: nix-prefetch-cvs CVSROOT MODULE [TAG [HASH]]" >&2
+    exit 1
+elif test -z "$module"; then
+    echo "syntax: nix-prefetch-cvs CVSROOT MODULE [TAG [HASH]]" >&2
+    exit 1
+fi
+
+
+mkTempDir() {
+    # nix>=2.20 rejects adding symlinked paths to the store, so use realpath
+    # to resolve to a physical path. https://github.com/NixOS/nix/issues/11941
+    tmpPath="$(realpath "$(mktemp -d --tmpdir nix-prefetch-csv-XXXXXXXX)")"
+    trap removeTempDir EXIT
+}
+
+removeTempDir() {
+    rm -rf "$tmpPath"
+}
+
+
+# If the hash was given, a file with that hash may already be in the
+# store.
+if test -n "$expHash"; then
+    finalPath=$(nix-store --print-fixed-path --recursive "$hashType" "$expHash" cvs-export)
+    if ! nix-store --check-validity "$finalPath" 2> /dev/null; then
+        finalPath=
+    fi
+    hash=$expHash
+fi
+
+
+# If we don't know the hash or a path with that hash doesn't exist,
+# download the file and add it to the store.
+if test -z "$finalPath"; then
+
+    mkTempDir
+    tmpFile=$tmpPath/cvs-export
+    #mkdir $tmpPath
+
+    # Perform the checkout.
+    if test -z "$tag"; then
+        args=(-D "now")
+    elif test "${USE_DATE:-}" = "1"; then
+        args=(-D "$tag")
+    else
+        args=(-r "$tag")
+    fi
+    (cd "$tmpPath" && cvs -f -z0 -d $cvsRoot export "${args[*]}" -d cvs-export $module >&2)
+
+    # Compute the hash.
+    hash=$(nix-hash --type $hashType ${hashFormat:-"--sri"} $tmpFile)
+    if ! test -n "${QUIET:-}"; then echo "hash is $hash" >&2; fi
+
+    # Add the downloaded file to the Nix store.
+    finalPath=$(nix-store --add-fixed --recursive "$hashType" $tmpFile)
+
+    if test -n "$expHash" -a "$expHash" != "$hash"; then
+        echo "hash mismatch for CVS root \`$cvsRoot'"
+        exit 1
+    fi
+fi
+
+if ! test -n "${QUIET:-}"; then echo "path is $finalPath" >&2; fi
+
+echo $hash
+
+if test -n "${PRINT_PATH:-}"; then
+    echo $finalPath
+fi
diff --git a/pkgs/by-name/ni/nix-prefetch-cvs/package.nix b/pkgs/by-name/ni/nix-prefetch-cvs/package.nix
new file mode 100644
index 000000000000..7bc2eb3a22de
--- /dev/null
+++ b/pkgs/by-name/ni/nix-prefetch-cvs/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  makeWrapper,
+  bash,
+  coreutils,
+  gnused,
+  cvs,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nix-prefetch-cvs";
+  version = "1.0.0";
+
+  strictDeps = true;
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ bash ];
+
+  dontUnpack = true;
+
+  installPhase = ''
+    install -vD ${./nix-prefetch-cvs.sh} $out/bin/$pname;
+    wrapProgram $out/bin/$pname --prefix PATH : ${
+      lib.makeBinPath [
+        cvs
+        coreutils
+        gnused
+      ]
+    } --set HOME /homeless-shelter
+  '';
+
+  preferLocalBuild = true;
+
+  meta = {
+    description = "Script used to obtain source hashes for fetchcvs";
+    maintainers = with lib.maintainers; [ bennofs ];
+    platforms = lib.platforms.unix;
+    mainProgram = "nix-prefetch-cvs";
+  };
+})
diff --git a/pkgs/by-name/ni/nix-prefetch-darcs/nix-prefetch-darcs.sh b/pkgs/by-name/ni/nix-prefetch-darcs/nix-prefetch-darcs.sh
new file mode 100644
index 000000000000..0ef93835d540
--- /dev/null
+++ b/pkgs/by-name/ni/nix-prefetch-darcs/nix-prefetch-darcs.sh
@@ -0,0 +1,185 @@
+#!/usr/bin/env bash
+set -euo pipefail
+
+quiet=
+name="fetchdarcs"
+repository=
+tag=
+context=
+darcs_hash=
+exp_hash=
+
+usage() {
+    echo "Usage: nix-prefetch-darcs [options] [REPOSITORY] [FILENAME [EXPECTED-HASH]]"
+    echo
+    echo "Options:"
+    echo "  --quiet               Suppress most error messages."
+    echo "  --name <NAME>         Symbolic store path name to use for the result."
+    echo "  --repo <REPOSITORY>   URL for the Darcs repository."
+    echo "  --tag <REGEXP>        Clone specified by tag matching a regular expression."
+    echo "  --context <FILENAME>  Clone specified by context file."
+    echo "  --darcs-hash <HASH>   Clone specified by hash. WARN: hash order is fickle by design."
+    echo "  --hash <HASH>         Expected hash."
+    echo "  --help                Show this help message."
+}
+
+# Argument parsing
+while [ $# -gt 0 ]; do
+    case "$1" in
+        --quiet)
+          quiet=1; shift 1 ;;
+        --name)
+            name="$2"; shift 2 ;;
+        --repo)
+            repository="$2"; shift 2 ;;
+        --tag)
+            tag="$2"; shift 2 ;;
+        --context)
+            context="$2"; shift 2 ;;
+        --darcs-hash)
+            darcs_hash="$2"; shift 2 ;;
+        --hash)
+            exp_hash="$2"; shift 2 ;;
+        --help)
+            usage; exit 0 ;;
+        *)
+            # Positional arguments
+            if [ -z "$repository" ]; then
+                repository="$1"
+                shift
+            elif [ -z "$context" ]; then
+                context="$1"
+                shift
+            elif [ -z "$exp_hash" ]; then
+                exp_hash="$1"
+                shift
+            else
+                echo "Error: Too many arguments" >&2
+                usage
+                exit 1
+            fi
+            ;;
+    esac
+done
+
+if [ -z "$repository" ]; then
+    echo "Error: URL for repository is required." >&2
+    echo >&2
+    usage
+    exit 1
+fi
+
+state_flag_count=0
+[ -n "$tag" ] && state_flag_count=$(( state_flag_count + 1 ))
+[ -n "$context" ] && state_flag_count=$(( state_flag_count + 1 ))
+[ -n "$darcs_hash" ] && state_flag_count=$(( state_flag_count + 1 ))
+
+if [ "$state_flag_count" -gt 1 ]; then
+    echo "Error: no more than 1 of --tag, --context, --darcs-hash flags can be set. $state_flag_count were set." >&2
+    echo >&2
+    usage
+    exit 1
+elif [ -n "$context" ]; then
+    if [ ! -s "$context" ]; then
+        echo "Error: context file must be readable & non-empty @ “$context”" >&2
+        echo >&2
+        usage
+        exit 1
+    else
+        context="$(realpath "$context")"
+    fi
+fi
+
+weak_hash=
+hash=
+hash_algo="${NIX_HASH_ALGO:-"sha256"}"
+hash_format="${hashFormat:-"--base32"}"
+final_path=
+final_context=
+
+# If the hash was given, a file with that hash may already be in the
+# store.
+if [ -n "$exp_hash" ]; then
+    final_path=$(nix-store --print-fixed-path --recursive "$hash_algo" "$exp_hash" "$name")
+    if ! nix-store --check-validity "$final_path" 2> /dev/null; then
+        final_path=""
+    fi
+    hash="$exp_hash"
+fi
+
+# If we don’t know the hash or a path with that hash doesn’t exist,
+# download the file and add it to the store.
+if [ -z "$final_path" ]; then
+    tmp_clone="$(realpath ${quiet:+--quiet} "$(mktemp ${quiet:+--quiet} -d --tmpdir darcs-clone-tmp-XXXXXXXX)")"
+    trap "rm -rf \"$tmp_clone\"" EXIT
+
+    clone_args="--lazy"
+    if [ -n "$quiet" ]; then
+        clone_args="$clone_args --quiet"
+    fi
+    if [ -n "$tag" ]; then
+        clone_args="$clone_args --tag=$tag"
+    elif [ -n "$context" ]; then
+        clone_args="$clone_args --context=$context"
+    elif [ -n "$darcs_hash" ]; then
+        clone_args="$clone_args --to-hash=$darcs_hash"
+    fi
+
+    cd "$tmp_clone"
+    # Do not print Darcs progress to stdout (else stdout isn’t parsable JSON)
+    if [ -t 1 ]; then
+        darcs clone $clone_args "$repository" "$name" >/dev/tty
+    else
+        darcs clone $clone_args "$repository" "$name" >/dev/null
+    fi
+    # Will put the current Darcs context into the store.
+    new_context="$tmp_clone/${name}-context.txt"
+    darcs log --repodir="$tmp_clone/$name" --context > "$new_context"
+    final_context="$(nix-store --add-fixed "$hash_algo" "$new_context")"
+    # Darcs has a weak hash using the XOR of the patch hashes which is useful
+    # for other scripts
+    # https://darcs.net/Internals/Hashes
+    weak_hash="$(darcs show repo --repodir="$tmp_clone/$name" | awk '/^[[:space:]]*Weak Hash:/ { sub(/^[[:space:]]*Weak Hash:[[:space:]]*/, "", $0); printf $0 }')"
+    date="$(darcs log --repodir="$tmp_clone/$name" --max-count 1 | awk '/^Date:/ { sub(/^Date:[[:space:]]*/, "", $0); printf $0 }')"
+    date="$(date -u -d "$date" "+%Y-%m-%dT%H:%M:%SZ")"
+    rm -rf "$tmp_clone/$name/_darcs"
+
+    hash="$(nix-hash --type "$hash_algo" "$hash_format" "$tmp_clone/$name")"
+    final_path=$(nix-store --add-fixed --recursive "$hash_algo" "$tmp_clone/$name")
+
+    if [ -n "$exp_hash" ] && [ "$exp_hash" != "$hash" ]; then
+        echo "Hash mismatch for “$repository”" >&2
+        echo "Expected: $exp_hash" >&2
+        echo "Got:      $hash" >&2
+        exit 1
+    fi
+fi
+
+json_escape() {
+    printf '%s' "$1" | jq -Rs .
+}
+
+cat <<EOF
+{
+    "repository": $(json_escape "$repository"),
+EOF
+if [ -n "$tag" ]; then cat <<EOF
+    "tag": $(json_escape "$tag"),
+EOF
+elif [ -n "$darcs_hash" ]; then cat <<EOF
+    "darcs-hash": $(json_escape "$darcs_hash"),
+EOF
+fi; if [ -n "$weak_hash" ]; then cat <<EOF
+    "weak-hash": $(json_escape "$weak_hash"),
+EOF
+fi; if [ -s "$final_context" ]; then cat <<EOF
+    "context": $(json_escape "$final_context"),
+EOF
+fi; cat <<EOF
+    "date": "$date",
+    "path": "$final_path",
+    $(json_escape "$hash_algo"): $(json_escape "$hash"),
+    "hash": "$(nix-hash --to-sri --type "$hash_algo" "$hash")"
+}
+EOF
+# vim: noet ci pi sts=0
diff --git a/pkgs/by-name/ni/nix-prefetch-darcs/package.nix b/pkgs/by-name/ni/nix-prefetch-darcs/package.nix
new file mode 100644
index 000000000000..ee3accf630b5
--- /dev/null
+++ b/pkgs/by-name/ni/nix-prefetch-darcs/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  makeWrapper,
+  bash,
+  coreutils,
+  gnused,
+  darcs,
+  cacert,
+  gawk,
+  jq,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nix-prefetch-darcs";
+  version = "1.0.0";
+
+  strictDeps = true;
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ bash ];
+
+  dontUnpack = true;
+
+  installPhase = ''
+    install -vD ${./nix-prefetch-darcs.sh} $out/bin/$pname;
+    wrapProgram $out/bin/$pname --prefix PATH : ${
+      lib.makeBinPath [
+        darcs
+        cacert
+        gawk
+        jq
+        coreutils
+        gnused
+      ]
+    } --set HOME /homeless-shelter
+  '';
+
+  preferLocalBuild = true;
+
+  meta = {
+    description = "Script used to obtain source hashes for fetchdarcs";
+    maintainers = with lib.maintainers; [ bennofs ];
+    platforms = lib.platforms.unix;
+    mainProgram = "nix-prefetch-darcs";
+  };
+})
diff --git a/pkgs/by-name/ni/nix-prefetch-git/nix-prefetch-git.sh b/pkgs/by-name/ni/nix-prefetch-git/nix-prefetch-git.sh
new file mode 100755
index 000000000000..9b8e9bca04c8
--- /dev/null
+++ b/pkgs/by-name/ni/nix-prefetch-git/nix-prefetch-git.sh
@@ -0,0 +1,545 @@
+#!/usr/bin/env bash
+set -euo pipefail
+
+url=
+rev=
+expHash=
+hashType=${NIX_HASH_ALGO:-}
+deepClone=${NIX_PREFETCH_GIT_DEEP_CLONE:-}
+leaveDotGit=${NIX_PREFETCH_GIT_LEAVE_DOT_GIT:-}
+fetchSubmodules=
+fetchLFS=
+builder=
+fetchTags=
+branchName=${NIX_PREFETCH_GIT_BRANCH_NAME:-}
+
+# ENV params
+out=${out:-}
+http_proxy=${http_proxy:-}
+
+# NOTE: use of NIX_GIT_SSL_CAINFO is for backwards compatibility; NIX_SSL_CERT_FILE is preferred
+# as of PR#303307
+GIT_SSL_CAINFO=${NIX_GIT_SSL_CAINFO:-${NIX_SSL_CERT_FILE:-}}
+
+# populated by clone_user_rev()
+fullRev=
+humanReadableRev=
+commitDate=
+commitDateStrict8601=
+finalPath=
+hash=
+
+if test -n "$deepClone"; then
+    deepClone=true
+else
+    deepClone=
+fi
+
+if test "$leaveDotGit" != 1; then
+    leaveDotGit=
+else
+    leaveDotGit=true
+fi
+
+usage(){
+    echo  >&2 "syntax: nix-prefetch-git [options] [URL [REVISION [EXPECTED-HASH]]]
+
+Options:
+      --out path      Path where the output would be stored.
+      --url url       Any url understood by 'git clone'.
+      --rev ref       Any sha1 or references (such as refs/heads/master)
+      --hash h        Expected hash.
+      --name n        Symbolic store path name to use for the result (default: based on URL)
+      --branch-name   Branch name to check out into
+      --sparse-checkout Only fetch and checkout part of the repository.
+      --non-cone-mode Use non-cone mode for sparse checkouts.
+      --deepClone     Clone the entire repository.
+      --no-deepClone  Make a shallow clone of just the required ref.
+      --leave-dotGit  Keep the .git directories.
+      --fetch-lfs     Fetch git Large File Storage (LFS) files.
+      --fetch-submodules Fetch submodules.
+      --fetch-tags    Fetch all tags (useful for git describe).
+      --builder       Clone as fetchgit does, but url, rev, and out option are mandatory.
+      --no-add-path   Do not actually add the contents of the git repo to the store.
+      --root-dir dir  Directory in the repository that will be copied to the output instead of the full repository.
+      --quiet         Only print the final json summary.
+"
+    exit 1
+}
+
+# some git commands print to stdout, which would contaminate our JSON output
+clean_git(){
+    git "$@" >&2
+}
+
+argi=0
+argfun=""
+for arg; do
+    if test -z "$argfun"; then
+        case $arg in
+            --out) argfun=set_out;;
+            --url) argfun=set_url;;
+            --rev) argfun=set_rev;;
+            --hash) argfun=set_hashType;;
+            --name) argfun=set_symbolicName;;
+            --branch-name) argfun=set_branchName;;
+            --deepClone) deepClone=true;;
+            --sparse-checkout) argfun=set_sparseCheckout;;
+            --non-cone-mode) nonConeMode=true;;
+            --quiet) QUIET=true;;
+            --no-deepClone) deepClone=;;
+            --leave-dotGit) leaveDotGit=true;;
+            --fetch-lfs) fetchLFS=true;;
+            --fetch-submodules) fetchSubmodules=true;;
+            --fetch-tags) fetchTags=true;;
+            --builder) builder=true;;
+            --no-add-path) noAddPath=true;;
+            --root-dir) argfun=set_rootDir;;
+            -h|--help) usage; exit;;
+            *)
+                : $((++argi))
+                case $argi in
+                    1) url=$arg;;
+                    2) rev=$arg;;
+                    3) expHash=$arg;;
+                    *) exit 1;;
+                esac
+                ;;
+        esac
+    else
+        case $argfun in
+            set_*)
+                var=${argfun#set_}
+                eval "$var=$(printf %q "$arg")"
+                ;;
+        esac
+        argfun=""
+    fi
+done
+
+if test -z "$url"; then
+    usage
+fi
+
+
+init_remote(){
+    local url=$1
+    clean_git init --initial-branch=master
+    clean_git remote add origin "$url"
+    if [ -n "${sparseCheckout:-}" ]; then
+        git config remote.origin.partialclonefilter "blob:none"
+        echo "$sparseCheckout" | git sparse-checkout set --stdin ${nonConeMode:+--no-cone}
+    fi
+    ( [ -n "$http_proxy" ] && clean_git config --global http.proxy "$http_proxy" ) || true
+    local proxy_pairs i
+    read -a proxy_pairs <<< "${FETCHGIT_HTTP_PROXIES:-}"
+    for ((i = 1; i < ${#proxy_pairs[@]}; i += 2)); do
+        clean_git config --global "http.${proxy_pairs[$i - 1]}.proxy" "${proxy_pairs[$i]}"
+    done
+}
+
+# Return the reference of an hash if it exists on the remote repository.
+ref_from_hash(){
+    local hash=$1
+    git ls-remote origin | sed -n "\,$hash\t, { s,\(.*\)\t\(.*\),\2,; p; q}"
+}
+
+# Return the hash of a reference if it exists on the remote repository.
+hash_from_ref(){
+    local ref=$1
+    git ls-remote origin | sed -n "\,\t$ref, { s,\(.*\)\t\(.*\),\1,; p; q}"
+}
+
+# Returns a name based on the url and reference
+#
+# This function needs to be in sync with nix's fetchgit implementation
+# of urlToName() to re-use the same nix store paths.
+url_to_name(){
+    local url=$1
+    local ref=$2
+    local base
+    base=$(basename "$url" .git | cut -d: -f2)
+
+    if test -n "${rootDir:-}"; then
+        # Sanitize by removing leading dots and replacing all invalid character sequences with dashes.
+        # See sanitizeDerivationName in ../../../lib/strings.nix for reference.
+        echo "$base-$(sed -E 's/^\.+//;s/[^[:alnum:]+._?=-]+/-/g' <<< ${rootDir:-})"
+    else
+        if [[ $ref =~ ^[a-z0-9]+$ ]]; then
+            echo "$base-${ref:0:7}"
+        else
+            echo "$base"
+        fi
+    fi
+}
+
+# Fetch and checkout the right sha1
+checkout_hash(){
+    local hash="$1"
+    local ref="$2"
+
+    if test -z "$hash"; then
+        hash=$(hash_from_ref "$ref")
+    fi
+
+    [[ -z "$deepClone" ]] && \
+    clean_git fetch ${builder:+--progress} --depth=1 origin "$hash" || \
+    clean_git fetch -t ${builder:+--progress} origin || return 1
+
+    local object_type=$(git cat-file -t "$hash")
+    if [[ "$object_type" == "commit" || "$object_type" == "tag" ]]; then
+        clean_git checkout -b "$branchName" "$hash" || return 1
+    elif [[ "$object_type" == "tree" ]]; then
+        clean_git config user.email "nix-prefetch-git@localhost"
+        clean_git config user.name "nix-prefetch-git"
+        local commit_id=$(git commit-tree "$hash" -m "Commit created from tree hash $hash")
+        clean_git checkout -b "$branchName" "$commit_id" || return 1
+    else
+        echo "Unrecognized git object type: $object_type"
+        return 1
+    fi
+}
+
+# Fetch only a branch/tag and checkout it.
+checkout_ref(){
+    local hash="$1"
+    local ref="$2"
+
+    if [[ -n "$deepClone" ]]; then
+        # The caller explicitly asked for a deep clone.  Deep clones
+        # allow "git describe" and similar tools to work.  See
+        # https://marc.info/?l=nix-dev&m=139641582514772
+        # for a discussion.
+        return 1
+    fi
+
+    if test -z "$ref"; then
+        ref=$(ref_from_hash "$hash")
+    fi
+
+    if test -n "$ref"; then
+        # --depth option is ignored on http repository.
+        clean_git fetch ${builder:+--progress} --depth 1 origin +"$ref" || return 1
+        clean_git checkout -b "$branchName" FETCH_HEAD || return 1
+    else
+        return 1
+    fi
+}
+
+# Update submodules
+init_submodules(){
+    # shallow with leaveDotGit will change hashes
+    [[ -z "$deepClone" ]] && [[ -z "$leaveDotGit" ]] && \
+    clean_git submodule update --init --recursive --checkout -j ${NIX_BUILD_CORES:-1} --progress --depth 1 || \
+    clean_git submodule update --init --recursive --checkout -j ${NIX_BUILD_CORES:-1} --progress
+}
+
+clone(){
+    local top=$PWD
+    local dir="$1"
+    local url="$2"
+    local hash="$3"
+    local ref="$4"
+
+    cd "$dir"
+
+    # Initialize the repository.
+    init_remote "$url"
+
+    # Download data from the repository.
+    checkout_ref "$hash" "$ref" ||
+    checkout_hash "$hash" "$ref" || (
+        echo 1>&2 "Unable to checkout $hash$ref from $url."
+        exit 1
+    )
+
+    # Fetch all tags if requested
+    if test -n "$fetchTags"; then
+        echo "fetching all tags..." >&2
+        clean_git fetch origin 'refs/tags/*:refs/tags/*' || echo "warning: failed to fetch some tags" >&2
+    fi
+
+    # Checkout linked sources.
+    if test -n "$fetchSubmodules"; then
+        init_submodules
+    fi
+
+    if [ -z "$builder" ] && [ -f .topdeps ]; then
+        if tg help &>/dev/null; then
+            echo "populating TopGit branches..."
+            tg remote --populate origin
+        else
+            echo "WARNING: would populate TopGit branches but TopGit is not available" >&2
+            echo "WARNING: install TopGit to fix the problem" >&2
+        fi
+    fi
+
+    cd "$top"
+}
+
+# Remove all remote branches, remove tags not reachable from HEAD, do a full
+# repack and then garbage collect unreferenced objects.
+make_deterministic_repo(){
+    local repo="$1"
+
+    # run in sub-shell to not touch current working directory
+    (
+    cd "$repo"
+    # Remove files that contain timestamps or otherwise have non-deterministic
+    # properties.
+    if [ -f .git ]; then
+        local dotgit_content=$(<.git)
+        local dotgit_dir="${dotgit_content#gitdir: }"
+    else
+        local dotgit_dir=".git"
+    fi
+    pushd "$dotgit_dir" >/dev/null
+        rm -rf logs/ hooks/ index FETCH_HEAD ORIG_HEAD refs/remotes/origin/HEAD config
+    popd >/dev/null
+    # Remove all remote branches.
+    git branch -r | while read -r branch; do
+        clean_git branch -rD "$branch"
+    done
+
+    # Remove tags not reachable from HEAD. If we're exactly on a tag, don't
+    # delete it.
+    maybe_tag=$(git tag --points-at HEAD)
+    git tag --contains HEAD | while read -r tag; do
+        if [ "$tag" != "$maybe_tag" ]; then
+            clean_git tag -d "$tag"
+        fi
+    done
+
+    # Do a full repack. Must run single-threaded, or else we lose determinism.
+    clean_git config pack.threads 1
+    clean_git repack -A -d -f
+    rm -f "$dotgit_dir/config"
+
+    # Garbage collect unreferenced objects.
+    # Note: --keep-largest-pack prevents non-deterministic ordering of packs
+    #   listed in .git/objects/info/packs by only using a single pack
+    clean_git gc --prune=all --keep-largest-pack
+    )
+}
+
+
+clone_user_rev() {
+    local dir="$1"
+    local url="$2"
+    local rev="${3:-HEAD}"
+
+    if [ -n "$fetchLFS" ]; then
+        clean_git lfs install
+    fi
+
+    # Perform the checkout.
+    case "$rev" in
+        HEAD|refs/*)
+            clone "$dir" "$url" "" "$rev" 1>&2;;
+        *)
+            if test -z "$(echo "$rev" | tr -d 0123456789abcdef)"; then
+                clone "$dir" "$url" "$rev" "" 1>&2
+            else
+                # if revision is not hexadecimal it might be a tag
+                clone "$dir" "$url" "" "refs/tags/$rev" 1>&2
+            fi;;
+    esac
+
+    pushd "$dir" >/dev/null
+    fullRev=$( (git rev-parse "$rev" 2>/dev/null || git rev-parse "refs/heads/$branchName") | tail -n1)
+    humanReadableRev=$(git describe "$fullRev" 2> /dev/null || git describe --tags "$fullRev" 2> /dev/null || echo -- none --)
+    commitDate=$(git show -1 --no-patch --pretty=%ci "$fullRev")
+    commitDateStrict8601=$(git show -1 --no-patch --pretty=%cI "$fullRev")
+    popd >/dev/null
+
+    # Allow doing additional processing before .git removal
+    eval "${NIX_PREFETCH_GIT_CHECKOUT_HOOK:-}"
+    if test -z "$leaveDotGit"; then
+        echo "removing \`.git'..." >&2
+        find "$dir" -name .git -print0 | xargs -0 rm -rf
+    else
+        find "$dir" -name .git | while read -r gitdir; do
+            make_deterministic_repo "$(readlink -f "$(dirname "$gitdir")")"
+        done
+    fi
+}
+
+clone_user_rev_to_tmpfile(){
+    local url="$1"
+    local rev="${2:-HEAD}"
+
+    # nix>=2.20 rejects adding symlinked paths to the store, so use realpath
+    # to resolve to a physical path. https://github.com/NixOS/nix/issues/11941
+    tmpPath="$(realpath "$(mktemp -d --tmpdir git-checkout-tmp-XXXXXXXX)")"
+    exit_handlers+=(remove_tmpPath)
+
+    tmpOut="$tmpPath/out/$storePathName"
+    tmpClone="$tmpPath/clone"
+    mkdir -p "$tmpPath/out" "$tmpClone"
+
+    # Perform the checkout.
+    clone_user_rev "$tmpClone" "$url" "$rev"
+}
+
+exit_handlers=()
+
+run_exit_handlers() {
+    exit_status=$?
+    for handler in "${exit_handlers[@]}"; do
+        eval "$handler $exit_status"
+    done
+}
+
+trap run_exit_handlers EXIT
+
+quiet_exit_handler() {
+    exec 2>&3 3>&-
+    if [ $1 -ne 0 ]; then
+        cat "$errfile" >&2
+    fi
+    rm -f "$errfile"
+}
+
+quiet_mode() {
+    errfile="$(mktemp "${TMPDIR:-/tmp}/git-checkout-err-XXXXXXXX")"
+    exit_handlers+=(quiet_exit_handler)
+    exec 3>&2 2>"$errfile"
+}
+
+json_escape() {
+    local s="$1"
+    s="${s//\\/\\\\}" # \
+    s="${s//\"/\\\"}" # "
+    s="${s//^H/\\\b}" # \b (backspace)
+    s="${s//^L/\\\f}" # \f (form feed)
+    s="${s//
+/\\\n}" # \n (newline)
+    s="${s//^M/\\\r}" # \r (carriage return)
+    s="${s//   /\\t}" # \t (tab)
+    echo "$s"
+}
+
+print_results() {
+    hash="$1"
+    if ! test -n "${QUIET:-}"; then
+        echo "" >&2
+        echo "git revision is $fullRev" >&2
+        if test -n "${finalPath:-}"; then
+            echo "path is $finalPath" >&2
+        fi
+        echo "git human-readable version is $humanReadableRev" >&2
+        echo "Commit date is $commitDate" >&2
+        if test -n "${hash:-}"; then
+            echo "hash is $hash" >&2
+        fi
+    fi
+    if test -n "${hash:-}"; then
+        cat <<EOF
+{
+  "url": "$(json_escape "$url")",
+  "rev": "$(json_escape "$fullRev")",
+  "date": "$(json_escape "$commitDateStrict8601")",
+  "path": "$(json_escape "$finalPath")",
+  "$(json_escape "$hashType")": "$(json_escape "$hash")",
+  "hash": "$(nix-hash --to-sri --type $hashType $hash)",
+  "fetchLFS": $([[ -n "$fetchLFS" ]] && echo true || echo false),
+  "fetchSubmodules": $([[ -n "$fetchSubmodules" ]] && echo true || echo false),
+  "deepClone": $([[ -n "$deepClone" ]] && echo true || echo false),
+  "fetchTags": $([[ -n "$fetchTags" ]] && echo true || echo false),
+  "leaveDotGit": $([[ -n "$leaveDotGit" ]] && echo true || echo false),
+  "rootDir": "$(json_escape "${rootDir:-}")"
+}
+EOF
+    fi
+}
+
+remove_tmpPath() {
+    rm -rf "$tmpPath"
+}
+
+remove_tmpHomePath() {
+    chmod -R u+w "$tmpHomePath"
+    rm -rf "$tmpHomePath"
+}
+
+if test -n "${QUIET:-}"; then
+    quiet_mode
+fi
+
+if test -z "$branchName"; then
+    branchName=fetchgit
+fi
+
+if [ -v symbolicName ] && [ -n "${symbolicName:-}" ]; then
+    storePathName="$symbolicName"
+else
+    storePathName="$(url_to_name "$url" "$rev")"
+fi
+
+tmpHomePath="$(mktemp -d "${TMPDIR:-/tmp}/nix-prefetch-git-tmp-home-XXXXXXXXXX")"
+exit_handlers+=(remove_tmpHomePath)
+ln -s "${NETRC:-$HOME/.netrc}" "$tmpHomePath/.netrc"
+HOME="$tmpHomePath"
+unset XDG_CONFIG_HOME
+export GIT_CONFIG_NOSYSTEM=1
+
+if test -n "$builder"; then
+    test -n "$out" -a -n "$url" -a -n "$rev" || usage
+    if test -n "${rootDir:-}"; then
+        clone_user_rev_to_tmpfile "$url" "$rev"
+        mv "$tmpClone/${rootDir:-}" "$out"
+    else
+        mkdir -p "$out"
+        clone_user_rev "$out" "$url" "$rev"
+    fi
+else
+    if test -z "$hashType"; then
+        hashType=sha256
+    fi
+
+    # If the hash was given, a file with that hash may already be in the
+    # store.
+    if test -n "$expHash"; then
+        finalPath=$(nix-store --print-fixed-path --recursive "$hashType" "$expHash" "$storePathName")
+        if ! nix-store --check-validity "$finalPath" 2> /dev/null; then
+            finalPath=
+        fi
+        hash=$expHash
+    fi
+
+    # If we don't know the hash or a path with that hash doesn't exist,
+    # download the file and add it to the store.
+    if test -z "${finalPath:-}"; then
+        clone_user_rev_to_tmpfile "$url" "$rev"
+
+        if test -z "${rootDir:-}"; then
+            mv "$tmpClone" "$tmpOut"
+        else
+            mv "$tmpClone/${rootDir:-}" "$tmpOut"
+        fi
+
+        # Compute the hash.
+        hash=$(nix-hash --type $hashType --base32 "$tmpOut")
+
+        # Add the downloaded file to the Nix store.
+
+        if test -z "${noAddPath:-}"; then
+            finalPath=$(nix-store --add-fixed --recursive "$hashType" "$tmpOut") \
+                || { printf "maybe try again with \`nix-prefetch-git --no-add-path <...>' ?\n" >&2; exit 1; }
+        else
+            printf "the path for \`%s' has NOT been added to the store\n" "$url" >&2
+            finalPath=$(nix-store --print-fixed-path --recursive "$hashType" "$hash" "$storePathName")
+        fi
+
+        if test -n "$expHash" -a "$expHash" != "$hash"; then
+            echo "hash mismatch for URL \`$url'. Got \`$hash'; expected \`$expHash'." >&2
+            exit 1
+        fi
+    fi
+
+    print_results "$hash"
+
+    if test -n "${PRINT_PATH:-}"; then
+        echo "$finalPath"
+    fi
+fi
diff --git a/pkgs/by-name/ni/nix-prefetch-git/package.nix b/pkgs/by-name/ni/nix-prefetch-git/package.nix
new file mode 100644
index 000000000000..fb4f1e43c3d3
--- /dev/null
+++ b/pkgs/by-name/ni/nix-prefetch-git/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  makeWrapper,
+  bash,
+  coreutils,
+  gnused,
+  findutils,
+  gawk,
+  gitMinimal,
+  git-lfs,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nix-prefetch-git";
+  version = "1.0.0";
+
+  strictDeps = true;
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ bash ];
+
+  dontUnpack = true;
+
+  installPhase = ''
+    install -vD ${./nix-prefetch-git.sh} $out/bin/$pname;
+    wrapProgram $out/bin/$pname --prefix PATH : ${
+      lib.makeBinPath [
+        findutils
+        gawk
+        gitMinimal
+        git-lfs
+        coreutils
+        gnused
+      ]
+    } --set HOME /homeless-shelter
+  '';
+
+  preferLocalBuild = true;
+
+  meta = {
+    description = "Script used to obtain source hashes for fetchgit";
+    maintainers = with lib.maintainers; [ bennofs ];
+    platforms = lib.platforms.unix;
+    mainProgram = "nix-prefetch-git";
+  };
+})
diff --git a/pkgs/by-name/ni/nix-prefetch-hg/nix-prefetch-hg.sh b/pkgs/by-name/ni/nix-prefetch-hg/nix-prefetch-hg.sh
new file mode 100755
index 000000000000..8f0af7082c75
--- /dev/null
+++ b/pkgs/by-name/ni/nix-prefetch-hg/nix-prefetch-hg.sh
@@ -0,0 +1,84 @@
+#!/usr/bin/env bash
+set -euo pipefail
+
+url=$1
+rev=$2
+expHash=$3
+
+hashType="${NIX_HASH_ALGO:-sha256}"
+hashFormat=${hashFormat:-"--sri"}
+rev="${rev:-tip}"
+
+LOG() {
+  echo "$@" >&2
+}
+
+die() {
+  LOG "$@"
+  exit 1
+}
+
+if [[ -z "$url" || "$url" == "--help" ]]; then
+    die "Usage: nix-prefetch-hg URL [rev [EXPECTED-HASH]]"
+fi
+
+if [[ "${fetchSubrepos:-0}" == 1 ]]; then
+    subrepoClause=S
+else
+    subrepoClause=
+fi
+
+# If the hash was given, a file with that hash may already be in the
+# store.
+if [[ -n "$expHash" ]]; then
+    finalPath=$(nix-store --print-fixed-path --recursive "$hashType" "$expHash" hg-archive)
+    if ! nix-store --check-validity "$finalPath" 2> /dev/null; then
+        finalPath=
+    fi
+    hash="$expHash"
+fi
+
+
+# If we don't know the hash or a path with that hash doesn't exist,
+# download the file and add it to the store.
+if [[ -z "$finalPath" ]]; then
+    # nix>=2.20 rejects adding symlinked paths to the store, so use realpath
+    # to resolve to a physical path. https://github.com/NixOS/nix/issues/11941
+    tmpPath="$(realpath "$(mktemp -d --tmpdir hg-checkout-tmp-XXXXXXXX)")"
+    cleanup() { x=$?; rm -rf "$tmpPath"; exit $x; }; trap cleanup EXIT
+
+    tmpArchive="$tmpPath/hg-archive"
+
+    # Perform the checkout.
+    if [[ "$url" != /* ]]; then
+      tmpClone="$tmpPath/hg-clone"
+      hg clone -q -y -U "$url" "$tmpClone" >&2
+    else
+      tmpClone=$url
+    fi
+    hg archive -q$subrepoClause -y -r "$rev" --cwd "$tmpClone" "$tmpArchive"
+    rm -f "$tmpArchive/.hg_archival.txt"
+
+    LOG "hg revision is $(cd "$tmpClone"; hg id -r "$rev" -i)"
+
+    # Compute the hash.
+    hash=$(nix-hash --type "$hashType" "${hashFormat:---sri}" "$tmpArchive")
+    if [[ -z "${QUIET:-}" ]]; then LOG "hash is $hash"; fi
+
+    # Add the downloaded file to the Nix store.
+    finalPath=$(nix-store --add-fixed --recursive "$hashType" "$tmpArchive")
+
+    if [[ -n "$expHash" && "$expHash" != "$hash" ]]; then
+        die "ERROR: hash mismatch for URL \`$url'"
+    fi
+
+
+fi
+
+if [[ -z "${QUIET:-}" ]]; then LOG "path is $finalPath"; fi
+
+echo "$hash"
+
+if [[ -n "${PRINT_PATH:-}" ]]; then
+    echo "$finalPath"
+fi
diff --git a/pkgs/by-name/ni/nix-prefetch-hg/package.nix b/pkgs/by-name/ni/nix-prefetch-hg/package.nix
new file mode 100644
index 000000000000..7659ca7c6f47
--- /dev/null
+++ b/pkgs/by-name/ni/nix-prefetch-hg/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  makeWrapper,
+  bash,
+  coreutils,
+  gnused,
+  mercurial,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nix-prefetch-hg";
+  version = "1.0.0";
+
+  strictDeps = true;
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ bash ];
+
+  dontUnpack = true;
+
+  installPhase = ''
+    install -vD ${./nix-prefetch-hg.sh} $out/bin/$pname;
+    wrapProgram $out/bin/$pname --prefix PATH : ${
+      lib.makeBinPath [
+        mercurial
+        coreutils
+        gnused
+      ]
+    } --set HOME /homeless-shelter
+  '';
+
+  preferLocalBuild = true;
+
+  meta = {
+    description = "Script used to obtain source hashes for fetchhg";
+    maintainers = with lib.maintainers; [ bennofs ];
+    platforms = lib.platforms.unix;
+    mainProgram = "nix-prefetch-hg";
+  };
+})
diff --git a/pkgs/by-name/ni/nix-prefetch-pijul/nix-prefetch-pijul.sh b/pkgs/by-name/ni/nix-prefetch-pijul/nix-prefetch-pijul.sh
new file mode 100644
index 000000000000..2d1d3d92cbde
--- /dev/null
+++ b/pkgs/by-name/ni/nix-prefetch-pijul/nix-prefetch-pijul.sh
@@ -0,0 +1,146 @@
+#!/usr/bin/env bash
+set -euo pipefail
+
+name="fetchpijul"
+remote=
+channel="main"
+change=
+state=
+date=
+exp_hash=
+
+usage() {
+    echo "Usage: nix-prefetch-pijul [options] [REMOTE] [STATE [EXPECTED-HASH]]"
+    echo
+    echo "Options:"
+    echo "  --name <NAME>        Symbolic store path name to use for the result."
+    echo "  --remote <REMOTE>    URL for the Pijul repository."
+    echo "  --change <CHANGE>    Clone a specific change."
+    echo "  --state <STATE>      Clone a specific state."
+    echo "  --channel <CHANNEL>  Channel name (default: ‘main’)."
+    echo "  --hash <HASH>        Expected hash."
+    echo "  --help               Show this help message."
+}
+
+# Argument parsing
+while [ $# -gt 0 ]; do
+    case "$1" in
+        --name)
+            name="$2"; shift 2 ;;
+        --remote)
+            remote="$2"; shift 2 ;;
+        --channel)
+            channel="$2"; shift 2 ;;
+        --change)
+            change="$2"; shift 2 ;;
+        --state)
+            state="$2"; shift 2 ;;
+        --hash)
+            exp_hash="$2"; shift 2 ;;
+        --help)
+            usage; exit 0 ;;
+        *)
+            # Positional arguments
+            if [ -z "$remote" ]; then
+                remote="$1"
+                shift
+            elif [ -z "$state" ]; then
+                state="$1"
+                shift
+            elif [ -z "$exp_hash" ]; then
+                exp_hash="$1"
+                shift
+            else
+                echo "Error: Too many arguments" >&2
+                usage
+                exit 1
+            fi
+            ;;
+    esac
+done
+
+if [ -z "$remote" ]; then
+    echo "Error: URL for remote is required." >&2
+    echo >&2
+    usage
+    exit 1
+elif [ -n "$change" -a -n "$state" ]; then
+    echo "Error: Only one of ‘change’ or ‘state’ can be set" >&2
+    echo >&2
+    usage
+    exit 1
+fi
+
+hash=
+hash_algo="${NIX_HASH_ALGO:-"sha256"}"
+hash_format="${hashFormat:-"--base32"}"
+final_path=
+
+# If the hash was given, a file with that hash may already be in the
+# store.
+if [ -n "$exp_hash" ]; then
+    final_path=$(nix-store --print-fixed-path --recursive "$hash_algo" "$exp_hash" "$name")
+    if ! nix-store --check-validity "$final_path" 2> /dev/null; then
+        final_path=""
+    fi
+    hash="$exp_hash"
+fi
+
+# If we don’t know the hash or a path with that hash doesn’t exist,
+# download the file and add it to the store.
+if [ -z "$final_path" ]; then
+    tmp_clone="$(realpath "$(mktemp -d --tmpdir pijul-clone-tmp-XXXXXXXX)")"
+    trap "rm -rf \"$tmp_clone\"" EXIT
+
+    clone_args="--channel $channel"
+    if [ -n "$change" ]; then
+        clone_args="$clone_args --change $change"
+    elif [ -n "$state" ]; then
+        clone_args="$clone_args --state $state"
+    fi
+
+    cd "$tmp_clone"
+    pijul clone $clone_args "$remote" "$name"
+    latest_log="$(pijul log --repository "$tmp_clone/$name" --limit 1)"
+    # State is a stable reference is a stable reference for the patchset that
+    # doesn't depend on patch order. As a result, it will always be included.
+    if [ -z "$state" ]; then
+        state="$(printf "%s" "$latest_log" | awk '/^State:/ {printf $2}')"
+    fi
+    date="$(printf "%s" "$latest_log" | awk '/^Date:/ { sub(/^Date:[[:space:]]*/, "", $0); printf $0 }')"
+    date="$(date -u -d "$date" "+%Y-%m-%dT%H:%M:%SZ")"
+
+    rm -rf "$tmp_clone/$name/.pijul"
+
+    hash="$(nix-hash --type "$hash_algo" "$hash_format" "$tmp_clone/$name")"
+    final_path=$(nix-store --add-fixed --recursive "$hash_algo" "$tmp_clone/$name")
+
+    if [ -n "$exp_hash" -a "$exp_hash" != "$hash" ]; then
+        echo "Hash mismatch for “$remote” @ “$channel”" >&2
+        echo "Expected: $exp_hash" >&2
+        echo "Got:      $hash" >&2
+        exit 1
+    fi
+fi
+
+json_escape() {
+    printf '%s' "$1" | jq -Rs .
+}
+
+cat <<EOF
+{
+    "remote": $(json_escape "$remote"),
+    "channel": $(json_escape "$channel"),
+EOF
+if [ -n "$change" ]; then cat <<EOF
+    "change": $(json_escape "$change"),
+EOF
+fi; cat <<EOF
+    "state": $(json_escape "$state"),
+    "date": $(json_escape "$date"),
+    "path": "$final_path",
+    $(json_escape "$hash_algo"): $(json_escape "$hash"),
+    "hash": "$(nix-hash --to-sri --type "$hash_algo" "$hash")"
+}
+EOF
+# vim: noet ci pi sts=0
diff --git a/pkgs/by-name/ni/nix-prefetch-pijul/package.nix b/pkgs/by-name/ni/nix-prefetch-pijul/package.nix
new file mode 100644
index 000000000000..be5ea98d4c93
--- /dev/null
+++ b/pkgs/by-name/ni/nix-prefetch-pijul/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  makeWrapper,
+  bash,
+  coreutils,
+  gnused,
+  gawk,
+  pijul,
+  cacert,
+  jq,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nix-prefetch-pijul";
+  version = "1.0.0";
+
+  strictDeps = true;
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ bash ];
+
+  dontUnpack = true;
+
+  installPhase = ''
+    install -vD ${./nix-prefetch-pijul.sh} $out/bin/$pname;
+    wrapProgram $out/bin/$pname --prefix PATH : ${
+      lib.makeBinPath [
+        gawk
+        pijul
+        cacert
+        jq
+        coreutils
+        gnused
+      ]
+    } --set HOME /homeless-shelter
+  '';
+
+  preferLocalBuild = true;
+
+  meta = {
+    description = "Script used to obtain source hashes for fetchpijul";
+    maintainers = with lib.maintainers; [ bennofs ];
+    platforms = lib.platforms.unix;
+    mainProgram = "nix-prefetch-pijul";
+  };
+})
diff --git a/pkgs/by-name/ni/nix-prefetch-scripts/package.nix b/pkgs/by-name/ni/nix-prefetch-scripts/package.nix
new file mode 100644
index 000000000000..13d998457da8
--- /dev/null
+++ b/pkgs/by-name/ni/nix-prefetch-scripts/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  buildEnv,
+  nix-prefetch-bzr,
+  nix-prefetch-cvs,
+  nix-prefetch-darcs,
+  nix-prefetch-git,
+  nix-prefetch-hg,
+  nix-prefetch-svn,
+  nix-prefetch-pijul,
+}:
+buildEnv {
+  name = "nix-prefetch-scripts";
+
+  paths = [
+    nix-prefetch-bzr
+    nix-prefetch-cvs
+    nix-prefetch-darcs
+    nix-prefetch-git
+    nix-prefetch-hg
+    nix-prefetch-svn
+    nix-prefetch-pijul
+  ];
+
+  meta = {
+    description = "Collection of all the nix-prefetch-* scripts which may be used to obtain source hashes";
+    maintainers = with lib.maintainers; [ bennofs ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/by-name/ni/nix-prefetch-svn/nix-prefetch-svn.sh b/pkgs/by-name/ni/nix-prefetch-svn/nix-prefetch-svn.sh
new file mode 100755
index 000000000000..af88a84bfa0e
--- /dev/null
+++ b/pkgs/by-name/ni/nix-prefetch-svn/nix-prefetch-svn.sh
@@ -0,0 +1,79 @@
+#!/usr/bin/env bash
+set -euo pipefail
+
+url=$1
+rev=$2
+expHash=$3
+
+hashType=${NIX_HASH_ALGO:-sha256}
+if test -z "${hashFormat:-}"; then
+    hashFormat=--sri
+fi
+
+if test -z "$url"; then
+    echo "syntax: nix-prefetch-svn URL [REVISION [EXPECTED-HASH]]" >&2
+    exit 1
+fi
+
+test -n "$rev" || rev="HEAD"
+
+repoName=$(echo $url | sed '
+  s,.*/\([^/]\+\)/trunk/*$,\1,;t
+  s,.*/\([^/]\+\)/branches/\([^/]\+\)/*$,\1-\2,;t
+  s,.*/\([^/]\+\)/tags/\([^/]\+\)/*$,\1-\2,;t
+  s,.*/\([^/]\+\)/*$,\1,;t
+')
+dstFile=$repoName-r$rev
+
+# If the hash was given, a file with that hash may already be in the
+# store.
+if test -n "$expHash"; then
+    finalPath=$(nix-store --print-fixed-path --recursive "$hashType" "$expHash" $dstFile)
+    if ! nix-store --check-validity "$finalPath" 2> /dev/null; then
+        finalPath=
+    fi
+    hash=$expHash
+fi
+
+
+# If we don't know the hash or a path with that hash doesn't exist,
+# download the file and add it to the store.
+if test -z "$finalPath"; then
+    # nix>=2.20 rejects adding symlinked paths to the store, so use realpath
+    # to resolve to a physical path. https://github.com/NixOS/nix/issues/11941
+    tmpPath="$(realpath "$(mktemp -d --tmpdir svn-checkout-tmp-XXXXXXXX)")"
+    trap "rm -rf \"$tmpPath\"" EXIT
+
+    tmpFile="$tmpPath/$dstFile"
+
+    # Perform the checkout.
+    if test "$NIX_PREFETCH_SVN_LEAVE_DOT_SVN" != 1
+    then
+        command="export"
+    else
+        command="checkout"
+    fi
+
+    echo p | svn "$command" --quiet -r "$rev" "$url" "$tmpFile" >&2
+    echo "svn revision is $(svn info -r "$rev" "$url" | grep "Revision: " | cut -d' ' -f2)"
+
+    # Compute the hash.
+    hash=$(nix-hash --type $hashType ${hashFormat:---sri} $tmpFile)
+    if ! test -n "${QUIET:-}"; then echo "hash is $hash" >&2; fi
+
+    # Add the downloaded file to the Nix store.
+    finalPath=$(nix-store --add-fixed --recursive "$hashType" $tmpFile)
+
+    if test -n "$expHash" -a "$expHash" != "$hash"; then
+        echo "hash mismatch for URL \`$url'"
+        exit 1
+    fi
+fi
+
+if ! test -n "${QUIET:-}"; then echo "path is $finalPath" >&2; fi
+
+echo $hash
+
+if test -n "${PRINT_PATH:-}"; then
+    echo $finalPath
+fi
diff --git a/pkgs/by-name/ni/nix-prefetch-svn/package.nix b/pkgs/by-name/ni/nix-prefetch-svn/package.nix
new file mode 100644
index 000000000000..630252b53221
--- /dev/null
+++ b/pkgs/by-name/ni/nix-prefetch-svn/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  makeWrapper,
+  bash,
+  coreutils,
+  gnused,
+  subversion,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nix-prefetch-svn";
+  version = "1.0.0";
+
+  strictDeps = true;
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ bash ];
+
+  dontUnpack = true;
+
+  installPhase = ''
+    install -vD ${./nix-prefetch-svn.sh} $out/bin/$pname;
+    wrapProgram $out/bin/$pname --prefix PATH : ${
+      lib.makeBinPath [
+        subversion
+        coreutils
+        gnused
+      ]
+    } --set HOME /homeless-shelter
+  '';
+
+  preferLocalBuild = true;
+
+  meta = {
+    description = "Script used to obtain source hashes for fetchsvn";
+    maintainers = with lib.maintainers; [ bennofs ];
+    platforms = lib.platforms.unix;
+    mainProgram = "nix-prefetch-svn";
+  };
+})
diff --git a/pkgs/tools/package-management/nix-prefetch-scripts/default.nix b/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
deleted file mode 100644
index 6cab4931bca7..000000000000
--- a/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
+++ /dev/null
@@ -1,112 +0,0 @@
-{
-  lib,
-  stdenv,
-  makeWrapper,
-  buildEnv,
-  bash,
-  breezy,
-  cacert,
-  coreutils,
-  cvs,
-  darcs,
-  findutils,
-  gawk,
-  gitMinimal,
-  git-lfs,
-  gnused,
-  jq,
-  mercurial,
-  pijul,
-  subversion,
-}:
-
-let
-  mkPrefetchScript =
-    tool: src: deps:
-    stdenv.mkDerivation {
-      name = "nix-prefetch-${tool}";
-
-      strictDeps = true;
-      nativeBuildInputs = [ makeWrapper ];
-      buildInputs = [ bash ];
-
-      dontUnpack = true;
-
-      installPhase = ''
-        install -vD ${src} $out/bin/$name;
-        wrapProgram $out/bin/$name \
-          --prefix PATH : ${
-            lib.makeBinPath (
-              deps
-              ++ [
-                coreutils
-                gnused
-              ]
-            )
-          } \
-          --set HOME /homeless-shelter
-      '';
-
-      preferLocalBuild = true;
-
-      meta = with lib; {
-        description = "Script used to obtain source hashes for fetch${tool}";
-        maintainers = with maintainers; [ bennofs ];
-        platforms = platforms.unix;
-        mainProgram = "nix-prefetch-${tool}";
-      };
-    };
-in
-rec {
-  # No explicit dependency on Nix, as these can be used inside builders,
-  # and thus will cause dependency loops. When used _outside_ builders,
-  # we expect people to have a Nix implementation available ambiently.
-  nix-prefetch-bzr = mkPrefetchScript "bzr" ../../../build-support/fetchbzr/nix-prefetch-bzr [
-    breezy
-  ];
-  nix-prefetch-cvs = mkPrefetchScript "cvs" ../../../build-support/fetchcvs/nix-prefetch-cvs [ cvs ];
-  nix-prefetch-darcs = mkPrefetchScript "darcs" ../../../build-support/fetchdarcs/nix-prefetch-darcs [
-    darcs
-    cacert
-    gawk
-    jq
-  ];
-  nix-prefetch-git = mkPrefetchScript "git" ../../../build-support/fetchgit/nix-prefetch-git [
-    findutils
-    gawk
-    gitMinimal
-    git-lfs
-  ];
-  nix-prefetch-hg = mkPrefetchScript "hg" ../../../build-support/fetchhg/nix-prefetch-hg [
-    mercurial
-  ];
-  nix-prefetch-svn = mkPrefetchScript "svn" ../../../build-support/fetchsvn/nix-prefetch-svn [
-    subversion
-  ];
-  nix-prefetch-pijul = mkPrefetchScript "pijul" ../../../build-support/fetchpijul/nix-prefetch-pijul [
-    gawk
-    pijul
-    cacert
-    jq
-  ];
-
-  nix-prefetch-scripts = buildEnv {
-    name = "nix-prefetch-scripts";
-
-    paths = [
-      nix-prefetch-bzr
-      nix-prefetch-cvs
-      nix-prefetch-darcs
-      nix-prefetch-git
-      nix-prefetch-hg
-      nix-prefetch-svn
-      nix-prefetch-pijul
-    ];
-
-    meta = with lib; {
-      description = "Collection of all the nix-prefetch-* scripts which may be used to obtain source hashes";
-      maintainers = with maintainers; [ bennofs ];
-      platforms = platforms.unix;
-    };
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e723390ff4a1..7fee49779ef8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14031,17 +14031,6 @@ with pkgs;
 
   nix-prefetch-github = with python3Packages; toPythonApplication nix-prefetch-github;
 
-  inherit (callPackages ../tools/package-management/nix-prefetch-scripts { })
-    nix-prefetch-bzr
-    nix-prefetch-cvs
-    nix-prefetch-darcs
-    nix-prefetch-git
-    nix-prefetch-hg
-    nix-prefetch-pijul
-    nix-prefetch-svn
-    nix-prefetch-scripts
-    ;
-
   nix-tree = haskell.lib.compose.justStaticExecutables (haskellPackages.nix-tree);
 
   nix-serve-ng =
