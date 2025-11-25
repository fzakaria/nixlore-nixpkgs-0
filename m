From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/4]_nix-prefetch-darcs:_grep+cut+tr_=E2=86=92_awk?=
Date: Tue, 25 Nov 2025 14:22:50 +0000
Message-ID: <464945.patch.555c1f037917@nixpkgs.nixlore.dev>
In-Reply-To: <464945@nixpkgs.nixlore.dev>
References: <464945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464945/commits/555c1f0379177bddf6052a48ce83f12c38625a3d
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since AWK was introduced as a dependency, I can remove the grep
dependency
---
 pkgs/build-support/fetchdarcs/nix-prefetch-darcs | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchdarcs/nix-prefetch-darcs b/pkgs/build-support/fetchdarcs/nix-prefetch-darcs
index cbd90ea56df6..78dd9ed5d848 100755
--- a/pkgs/build-support/fetchdarcs/nix-prefetch-darcs
+++ b/pkgs/build-support/fetchdarcs/nix-prefetch-darcs
@@ -140,7 +140,7 @@ if [ -z "$final_path" ]; then
 	# Darcs has a weak hash using the XOR of the patch hashes which is useful
 	# for other scripts
 	# https://darcs.net/Internals/Hashes
-	weak_hash="$(darcs show repo | grep '^ *Weak Hash:' | cut -d: -f2- | tr -d "[:space:]")"
+	weak_hash="$(darcs show repo | awk '/^[[:space:]]*Weak Hash:/ { sub(/^[[:space:]]*Weak Hash:[[:space:]]*/, "", $0); printf $0 }')"
 	date="$(darcs log --repodir="$tmp_clone/$name" --max-count 1 | awk '/^Date:/ { sub(/^Date:[[:space:]]*/, "", $0); printf $0 }')"
 	date="$(date -u -d "$date" "+%Y-%m-%dT%H:%M:%SZ")"
 	cd - >/dev/null
