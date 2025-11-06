From: "Arsenii Zorin" <me@wrb.bz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pulumi-bin: allows to use gh account for update instead of GITHUB_TOKEN
Date: Thu, 06 Nov 2025 18:24:23 +0000
Message-ID: <459222.patch.5be113d1360a@nixpkgs.nixlore.dev>
In-Reply-To: <459222@nixpkgs.nixlore.dev>
References: <459222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459222/commits/5be113d1360a9a82d1cf16e8551835cf26d98958
X-GitHub-Login: wrbbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/pulumi-bin/update.sh | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/admin/pulumi-bin/update.sh b/pkgs/tools/admin/pulumi-bin/update.sh
index fb583e5ad18e..16385373a272 100755
--- a/pkgs/tools/admin/pulumi-bin/update.sh
+++ b/pkgs/tools/admin/pulumi-bin/update.sh
@@ -3,9 +3,12 @@
 # shellcheck shell=bash
 # Bash 3 compatible for Darwin
 
-if [ -z "${GITHUB_TOKEN}" ] || [ $# -ne 1 ]; then
-  echo >&2 "usage: GITHUB_TOKEN=… ./update.sh pulumi-version"
-  exit 1
+if ! gh auth status --hostname github.com >/dev/null 2>&1; then
+  if [ -z "${GITHUB_TOKEN}" ] || [ $# -ne 1 ]; then
+    echo >&2 "Login to github.com with gh or provide GITHUB_TOKEN env"
+    echo >&2 "usage: GITHUB_TOKEN=… ./update.sh pulumi-version"
+    exit 1
+  fi
 fi
 
 SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )
