From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] kuma-cp: migrate to by-name, preserve override behavior
Date: Tue, 07 Apr 2026 14:48:39 +0000
Message-ID: <507629.patch.eaa9da0b5f0a@nixpkgs.nixlore.dev>
In-Reply-To: <507629@nixpkgs.nixlore.dev>
References: <507629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507629/commits/eaa9da0b5f0ae060d0556c1377826ad3f44e1151
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kuma-cp/package.nix | 13 +++++++++++++
 pkgs/top-level/all-packages.nix     |  4 ----
 2 files changed, 13 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/ku/kuma-cp/package.nix

diff --git a/pkgs/by-name/ku/kuma-cp/package.nix b/pkgs/by-name/ku/kuma-cp/package.nix
new file mode 100644
index 000000000000..72943688219c
--- /dev/null
+++ b/pkgs/by-name/ku/kuma-cp/package.nix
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
index 4aaeaf3b5c80..df7b4e6de963 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9605,10 +9605,6 @@ with pkgs;
   linkerd_edge = callPackage ../applications/networking/cluster/linkerd/edge.nix { };
   linkerd_stable = linkerd;
 
-  kuma-cp = callPackage ../applications/networking/cluster/kuma {
-    components = [ "kuma-cp" ];
-    pname = "kuma-cp";
-  };
   kuma-dp = callPackage ../applications/networking/cluster/kuma {
     components = [ "kuma-dp" ];
     pname = "kuma-dp";
