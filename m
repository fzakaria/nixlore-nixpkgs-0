From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] homepage-dashboard: fix update script
Date: Mon, 04 Aug 2025 12:28:31 +0000
Message-ID: <430906.patch.4b1d8433465b@nixpkgs.nixlore.dev>
In-Reply-To: <430906@nixpkgs.nixlore.dev>
References: <430906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430906/commits/4b1d8433465b54a6db3d363dc2fc46dd5d22901a
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update script had begun failing due to changes
in how `pnpm` and `nodejs` are packaged in
`unstable`.

This change ensures the correct tools are present
in the environment, such that the update script
can succeed.
---
 pkgs/by-name/ho/homepage-dashboard/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ho/homepage-dashboard/update.sh b/pkgs/by-name/ho/homepage-dashboard/update.sh
index 55ca003e8e23..0c39ecc6e158 100755
--- a/pkgs/by-name/ho/homepage-dashboard/update.sh
+++ b/pkgs/by-name/ho/homepage-dashboard/update.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -I nixpkgs=./. -i bash -p curl jq git pnpm_10 sd
+#!nix-shell -I nixpkgs=./. -i bash -p curl jq git nodejs pnpm sd
 # shellcheck shell=bash
 set -euo pipefail
 nixpkgs="$(pwd)"
