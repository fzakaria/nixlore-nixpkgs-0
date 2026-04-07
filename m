From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] kumactl: migrate to by-name, preserve override behavior
Date: Tue, 07 Apr 2026 14:48:38 +0000
Message-ID: <507629.patch.7a650d019610@nixpkgs.nixlore.dev>
In-Reply-To: <507629@nixpkgs.nixlore.dev>
References: <507629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507629/commits/7a650d019610864fb1de019783eecf9164b6af64
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kumactl/package.nix | 13 +++++++++++++
 pkgs/top-level/all-packages.nix     |  4 ----
 2 files changed, 13 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/ku/kumactl/package.nix

diff --git a/pkgs/by-name/ku/kumactl/package.nix b/pkgs/by-name/ku/kumactl/package.nix
new file mode 100644
index 000000000000..72943688219c
--- /dev/null
+++ b/pkgs/by-name/ku/kumactl/package.nix
@@ -0,0 +1,13 @@
+{
+  kuma,
+  ...
+}@args:
+
+kuma.override (
+  {
+    pname = "kumactl";
+    isFull = false;
+    components = [ "kumactl" ];
+  }
+  // removeAttrs args [ "kuma" ]
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 30fcb148078c..4aaeaf3b5c80 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9605,10 +9605,6 @@ with pkgs;
   linkerd_edge = callPackage ../applications/networking/cluster/linkerd/edge.nix { };
   linkerd_stable = linkerd;
 
-  kumactl = callPackage ../applications/networking/cluster/kuma {
-    components = [ "kumactl" ];
-    pname = "kumactl";
-  };
   kuma-cp = callPackage ../applications/networking/cluster/kuma {
     components = [ "kuma-cp" ];
     pname = "kuma-cp";
