From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ci/update-pinned.sh: use nixpkgs from current dir, run npins upgrade too
Date: Tue, 09 Jun 2026 21:51:32 +0000
Message-ID: <530101.patch.1e8fd8b51520@nixpkgs.nixlore.dev>
In-Reply-To: <530101@nixpkgs.nixlore.dev>
References: <530101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530101/commits/1e8fd8b5152076c574b51ebeffd6556af6d3457a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use nixpkgs from the current directory because otherwise the npins used
could be outdated.

Also run npins upgrade as part of the script.

(cherry picked from commit 089cd8fbaca2ae8b49c3034ebb99bd9fdad6ff1c)
---
 ci/update-pinned.sh | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/ci/update-pinned.sh b/ci/update-pinned.sh
index 7e3a26695fe8..69ba7df9131d 100755
--- a/ci/update-pinned.sh
+++ b/ci/update-pinned.sh
@@ -1,8 +1,9 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p npins
+#!nix-shell -i bash -p npins -I nixpkgs=../
 
 set -euo pipefail
 
 cd "$(dirname "${BASH_SOURCE[0]}")"
 
+npins --lock-file pinned.json upgrade
 npins --lock-file pinned.json update
