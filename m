From: "Antoine Cotten" <hello@acotten.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cider-2: capture hotfix increment in update script
Date: Tue, 28 Jul 2026 20:56:04 +0000
Message-ID: <546826.patch.04f7f28c5a9d@nixpkgs.nixlore.dev>
In-Reply-To: <546826@nixpkgs.nixlore.dev>
References: <546826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546826/commits/04f7f28c5a9df100b34fe973d2d9b38d4433eea5
X-GitHub-Login: antoineco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cider has so far been following a semantic versioning, but the latest
hotfix release (v4.0.9.1) obliges us to consider a fourth segment in the
version to prevent the update bot from returning the package to its non
hotfixed version.
---
 pkgs/by-name/ci/cider-2/updater.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ci/cider-2/updater.sh b/pkgs/by-name/ci/cider-2/updater.sh
index 6c0166806e4c..ddc0cd6afbed 100755
--- a/pkgs/by-name/ci/cider-2/updater.sh
+++ b/pkgs/by-name/ci/cider-2/updater.sh
@@ -5,7 +5,7 @@ set -euo pipefail
 cd "$(dirname "${BASH_SOURCE[0]}")"
 
 LATEST_DEB=$(curl -s https://repo.cider.sh/apt/pool/main/ | \
-    grep -oP 'cider-v(\d+\.\d+\.\d+)-linux-x64\.deb' | \
+    grep -oP 'cider-v(\d+\.\d+\.\d+(?:\.\d+)?)-linux-x64\.deb' | \
     sort -rV | head -n 1)
 
 if [[ -z "$LATEST_DEB" ]]; then
