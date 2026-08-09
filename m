From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] lib/platforms/generate.sh: keep generated.json if evaluation fails
Date: Sun, 09 Aug 2026 18:46:59 +0000
Message-ID: <550871.patch.798bad8bca38@nixpkgs.nixlore.dev>
In-Reply-To: <550871@nixpkgs.nixlore.dev>
References: <550871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550871/commits/798bad8bca38535cb86a253eec6d7a0364829884
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we don't do this, we end up with an annoying malformed generated.json
and have to revert it somehow. Easy, but annoying, so let's just pay
attention to error codes and commit only when it's succeeded.
---
 lib/platforms/generate.sh | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/lib/platforms/generate.sh b/lib/platforms/generate.sh
index 3f43082a1baf..286215292d6b 100755
--- a/lib/platforms/generate.sh
+++ b/lib/platforms/generate.sh
@@ -1,5 +1,7 @@
 #!/usr/bin/env nix-shell
 #!nix-shell -p jq -i bash
+set -euo pipefail
 
 cd "$(dirname "$0")"
-nix-instantiate --eval --raw --expr 'builtins.toJSON (import ./generate.nix {})' | jq > generated.json
+json=$(nix-instantiate --eval --strict --json --expr 'import ./generate.nix { }' | jq .)
+printf '%s\n' "$json" > generated.json
