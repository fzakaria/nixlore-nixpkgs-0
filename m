From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] k3s: move go_runc_require.patch to top-level directory
Date: Tue, 06 Jan 2026 22:19:28 +0000
Message-ID: <477570.patch.3a3eac6705c6@nixpkgs.nixlore.dev>
In-Reply-To: <477570@nixpkgs.nixlore.dev>
References: <477570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477570/commits/3a3eac6705c68acc5c46f305ee14198281e92df7
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch will be needed in all versions later than 1.34
---
 .../cluster/k3s/1_34/go_runc_require.patch     | 15 ---------------
 .../networking/cluster/k3s/default.nix         |  7 +------
 .../cluster/k3s/go_runc_require.patch          | 18 ++++++++++++++++++
 3 files changed, 19 insertions(+), 21 deletions(-)
 delete mode 100644 pkgs/applications/networking/cluster/k3s/1_34/go_runc_require.patch
 create mode 100644 pkgs/applications/networking/cluster/k3s/go_runc_require.patch

diff --git a/pkgs/applications/networking/cluster/k3s/1_34/go_runc_require.patch b/pkgs/applications/networking/cluster/k3s/1_34/go_runc_require.patch
deleted file mode 100644
index 15a0cbb28137..000000000000
--- a/pkgs/applications/networking/cluster/k3s/1_34/go_runc_require.patch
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
diff --git a/pkgs/applications/networking/cluster/k3s/default.nix b/pkgs/applications/networking/cluster/k3s/default.nix
index 7825f8173191..710f46f59ee4 100644
--- a/pkgs/applications/networking/cluster/k3s/default.nix
+++ b/pkgs/applications/networking/cluster/k3s/default.nix
@@ -43,11 +43,6 @@ in
       }
     ) extraArgs).overrideAttrs
       {
-        patches = [
-          # Adds explicit require of opencontainers/runc to go.mod before version.sh is called and
-          # removes it afterwards so that later build commands don't complain about inconsistent
-          # vendoring.
-          ./1_34/go_runc_require.patch
-        ];
+        patches = [ ./go_runc_require.patch ];
       };
 }
diff --git a/pkgs/applications/networking/cluster/k3s/go_runc_require.patch b/pkgs/applications/networking/cluster/k3s/go_runc_require.patch
new file mode 100644
index 000000000000..8d8d5912afd1
--- /dev/null
+++ b/pkgs/applications/networking/cluster/k3s/go_runc_require.patch
@@ -0,0 +1,18 @@
+# Adds explicit require of opencontainers/runc to go.mod before version.sh is called and
+# removes it afterwards so that later build commands don't complain about inconsistent
+# vendoring.
+diff --git a/scripts/package-cli b/scripts/package-cli
+index a15d754926..bc450dbe4e 100755
+--- a/scripts/package-cli
++++ b/scripts/package-cli
+@@ -3,7 +3,10 @@ set -e -x
+ 
+ cd $(dirname $0)/..
+ 
++runc_require=$(grep "github.com/opencontainers/runc" go.mod | awk -F '=> ' '{print $2}' | xargs -0 printf 'require %s')
++echo "$runc_require" >> go.mod
+ . ./scripts/version.sh
++sed -i '$d' go.mod
+ 
+ GO=${GO-go}
+ 
