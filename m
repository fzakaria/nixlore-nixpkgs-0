From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/30] psitransfer: avoid prefetching src twice in updateScript
Date: Sun, 22 Nov 2026 23:05:47 +0000
Message-ID: <591897.patch.dc6da08d3ebb@nixpkgs.nixlore.dev>
In-Reply-To: <591897@nixpkgs.nixlore.dev>
References: <591897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591897/commits/dc6da08d3ebb9ad9afa930d49fc669bf5e1692a9
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/ps/psitransfer/update.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ps/psitransfer/update.sh b/pkgs/by-name/ps/psitransfer/update.sh
index c4d410c717bf..417f06b63e38 100755
--- a/pkgs/by-name/ps/psitransfer/update.sh
+++ b/pkgs/by-name/ps/psitransfer/update.sh
@@ -4,5 +4,5 @@
 set -euo pipefail
 
 nix-update psitransfer --src-only --version-regex='^v(\d+\.\d+\.\d+)$'
-nix-update psitransfer.app --version=skip
-nix-update psitransfer --version=skip
+nix-update psitransfer.app --version=skip --no-src
+nix-update psitransfer --version=skip --no-src
