From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] k3s: remove unneeded patch file
Date: Fri, 01 May 2026 08:13:52 +0000
Message-ID: <515339.patch.15be48cbc0f3@nixpkgs.nixlore.dev>
In-Reply-To: <515339@nixpkgs.nixlore.dev>
References: <515339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515339/commits/15be48cbc0f38614efd8ce85276b4e714e11e918
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cluster/k3s/1_35/go_runc_require.patch        | 15 ---------------
 1 file changed, 15 deletions(-)
 delete mode 100644 pkgs/applications/networking/cluster/k3s/1_35/go_runc_require.patch

diff --git a/pkgs/applications/networking/cluster/k3s/1_35/go_runc_require.patch b/pkgs/applications/networking/cluster/k3s/1_35/go_runc_require.patch
deleted file mode 100644
index 15a0cbb28137..000000000000
--- a/pkgs/applications/networking/cluster/k3s/1_35/go_runc_require.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/scripts/package-cli b/scripts/package-cli
-index a15d754926..bc450dbe4e 100755
---- a/scripts/package-cli
-+++ b/scripts/package-cli
-@@ -3,7 +3,10 @@ set -e -x
- 
- cd $(dirname $0)/..
- 
-+runc_require=$(grep "github.com/opencontainers/runc" go.mod | awk -F '=> ' '{print $2}' | xargs -0 printf 'require %s')
-+echo "$runc_require" >> go.mod
- . ./scripts/version.sh
-+sed -i '$d' go.mod
- 
- GO=${GO-go}
- 
