From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-prefetch-pijul: always show the state
Date: Tue, 18 Nov 2025 02:29:42 +0000
Message-ID: <462758.patch.e4c95117d999@nixpkgs.nixlore.dev>
In-Reply-To: <462758@nixpkgs.nixlore.dev>
References: <462758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462758/commits/e4c95117d99955a9968c7874c48d41d8f52d4e41
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As Pijul’s stable reference, downstream scripts *will* wish to have
access to this value.
---
 pkgs/build-support/fetchpijul/nix-prefetch-pijul         | 9 ++++++---
 .../package-management/nix-prefetch-scripts/default.nix  | 1 +
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/fetchpijul/nix-prefetch-pijul b/pkgs/build-support/fetchpijul/nix-prefetch-pijul
index 9ac6db078942..9428c38cc14f 100755
--- a/pkgs/build-support/fetchpijul/nix-prefetch-pijul
+++ b/pkgs/build-support/fetchpijul/nix-prefetch-pijul
@@ -100,6 +100,11 @@ if [ -z "$final_path" ]; then
 
 	cd "$tmp_clone"
 	pijul clone $clone_args "$remote" "$name"
+	# State is a stable reference is a stable reference for the patchset that
+	# doesn't depend on patch order. As a result, it will always be included.
+	if [ -z "$state" ]; then
+		state="$(pijul log --repository "$tmp_clone/$name" --state --limit 1 | awk '/^State:/ {printf $2}')"
+	fi
 	rm -rf "$tmp_clone/$name/.pijul"
 
 	hash="$(nix-hash --type "$hash_algo" "$hash_format" "$tmp_clone/$name")"
@@ -125,10 +130,8 @@ EOF
 if [ -n "$change" ]; then cat <<EOF
 	"change": $(json_escape "$change"),
 EOF
-elif [ -n "$state" ]; then cat <<EOF
-	"state": $(json_escape "$state"),
-EOF
 fi; cat <<EOF
+	"state": $(json_escape "$state"),
 	"path": "$final_path",
 	$(json_escape "$hash_algo"): $(json_escape "$hash"),
 	"hash": "$(nix-hash --to-sri --type "$hash_algo" "$hash")"
diff --git a/pkgs/tools/package-management/nix-prefetch-scripts/default.nix b/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
index c29ffbc84924..302ae5915a1f 100644
--- a/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
+++ b/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
@@ -83,6 +83,7 @@ rec {
     subversion
   ];
   nix-prefetch-pijul = mkPrefetchScript "pijul" ../../../build-support/fetchpijul/nix-prefetch-pijul [
+    gawk
     pijul
     cacert
     jq
