From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nix-prefetch-darcs: use --repodir & remove now-unneeded cd
Date: Tue, 25 Nov 2025 14:22:51 +0000
Message-ID: <464945.patch.d0690a04f871@nixpkgs.nixlore.dev>
In-Reply-To: <464945@nixpkgs.nixlore.dev>
References: <464945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464945/commits/d0690a04f871fa20ace980390bbde3a7608187fa
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchdarcs/nix-prefetch-darcs | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/fetchdarcs/nix-prefetch-darcs b/pkgs/build-support/fetchdarcs/nix-prefetch-darcs
index 78dd9ed5d848..9f169238d073 100755
--- a/pkgs/build-support/fetchdarcs/nix-prefetch-darcs
+++ b/pkgs/build-support/fetchdarcs/nix-prefetch-darcs
@@ -132,18 +132,16 @@ if [ -z "$final_path" ]; then
 	else
 		darcs clone $clone_args "$repository" "$name" >/dev/null
 	fi
-	cd "$tmp_clone/$name"
 	# Will put the current Darcs context into the store.
 	new_context="$tmp_clone/${name}-context.txt"
-	darcs log --context > "$new_context"
+	darcs log --repodir="$tmp_clone/$name" --context > "$new_context"
 	final_context="$(nix-store --add-fixed "$hash_algo" "$new_context")"
 	# Darcs has a weak hash using the XOR of the patch hashes which is useful
 	# for other scripts
 	# https://darcs.net/Internals/Hashes
-	weak_hash="$(darcs show repo | awk '/^[[:space:]]*Weak Hash:/ { sub(/^[[:space:]]*Weak Hash:[[:space:]]*/, "", $0); printf $0 }')"
+	weak_hash="$(darcs show repo --repodir="$tmp_clone/$name" | awk '/^[[:space:]]*Weak Hash:/ { sub(/^[[:space:]]*Weak Hash:[[:space:]]*/, "", $0); printf $0 }')"
 	date="$(darcs log --repodir="$tmp_clone/$name" --max-count 1 | awk '/^Date:/ { sub(/^Date:[[:space:]]*/, "", $0); printf $0 }')"
 	date="$(date -u -d "$date" "+%Y-%m-%dT%H:%M:%SZ")"
-	cd - >/dev/null
 	rm -rf "$tmp_clone/$name/_darcs"
 
 	hash="$(nix-hash --type "$hash_algo" "$hash_format" "$tmp_clone/$name")"
