From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nix-prefetch-darcs: show date
Date: Tue, 25 Nov 2025 14:22:49 +0000
Message-ID: <464945.patch.f3fae3b4d789@nixpkgs.nixlore.dev>
In-Reply-To: <464945@nixpkgs.nixlore.dev>
References: <464945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464945/commits/f3fae3b4d78900ec3696211fd701199636190d89
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchdarcs/nix-prefetch-darcs               | 3 +++
 pkgs/tools/package-management/nix-prefetch-scripts/default.nix | 1 +
 2 files changed, 4 insertions(+)

diff --git a/pkgs/build-support/fetchdarcs/nix-prefetch-darcs b/pkgs/build-support/fetchdarcs/nix-prefetch-darcs
index abe9b0199d6a..cbd90ea56df6 100755
--- a/pkgs/build-support/fetchdarcs/nix-prefetch-darcs
+++ b/pkgs/build-support/fetchdarcs/nix-prefetch-darcs
@@ -141,6 +141,8 @@ if [ -z "$final_path" ]; then
 	# for other scripts
 	# https://darcs.net/Internals/Hashes
 	weak_hash="$(darcs show repo | grep '^ *Weak Hash:' | cut -d: -f2- | tr -d "[:space:]")"
+	date="$(darcs log --repodir="$tmp_clone/$name" --max-count 1 | awk '/^Date:/ { sub(/^Date:[[:space:]]*/, "", $0); printf $0 }')"
+	date="$(date -u -d "$date" "+%Y-%m-%dT%H:%M:%SZ")"
 	cd - >/dev/null
 	rm -rf "$tmp_clone/$name/_darcs"
 
@@ -176,6 +178,7 @@ fi; if [ -s "$final_context" ]; then cat <<EOF
 	"context": $(json_escape "$final_context"),
 EOF
 fi; cat <<EOF
+	"date": "$date",
 	"path": "$final_path",
 	$(json_escape "$hash_algo"): $(json_escape "$hash"),
 	"hash": "$(nix-hash --to-sri --type "$hash_algo" "$hash")"
diff --git a/pkgs/tools/package-management/nix-prefetch-scripts/default.nix b/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
index 302ae5915a1f..6cab4931bca7 100644
--- a/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
+++ b/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
@@ -68,6 +68,7 @@ rec {
   nix-prefetch-darcs = mkPrefetchScript "darcs" ../../../build-support/fetchdarcs/nix-prefetch-darcs [
     darcs
     cacert
+    gawk
     jq
   ];
   nix-prefetch-git = mkPrefetchScript "git" ../../../build-support/fetchgit/nix-prefetch-git [
