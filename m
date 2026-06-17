From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] ci/update-pinned.sh: use nixpkgs from current dir, run npins upgrade too
Date: Wed, 17 Jun 2026 02:20:11 +0000
Message-ID: <532521.patch.3cb0aa0abaa5@nixpkgs.nixlore.dev>
In-Reply-To: <532521@nixpkgs.nixlore.dev>
References: <532521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532521/commits/3cb0aa0abaa5dbe3f41e82ab7ec2a660a4d1f11e
X-GitHub-Login: lebensterben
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
