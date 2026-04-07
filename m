From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] kuma-experimental: migrate to by-name, preserve override behavior
Date: Tue, 07 Apr 2026 14:48:37 +0000
Message-ID: <507629.patch.e7981edd8220@nixpkgs.nixlore.dev>
In-Reply-To: <507629@nixpkgs.nixlore.dev>
References: <507629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507629/commits/e7981edd82203d2d5e04d87526a93f27269d354a
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kuma-experimental/package.nix | 14 ++++++++++++++
 pkgs/top-level/all-packages.nix               |  5 -----
 2 files changed, 14 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/ku/kuma-experimental/package.nix

diff --git a/pkgs/by-name/ku/kuma-experimental/package.nix b/pkgs/by-name/ku/kuma-experimental/package.nix
new file mode 100644
index 000000000000..ce40b14f9fd2
--- /dev/null
+++ b/pkgs/by-name/ku/kuma-experimental/package.nix
@@ -0,0 +1,14 @@
+{
+  kuma,
+  ...
+}@args:
+
+kuma.override (
+  {
+    pname = "kuma-experimental";
+    isFull = true;
+    enableGateway = true;
+
+  }
+  // removeAttrs args [ "kuma" ]
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bf76d05630dd..30fcb148078c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9605,11 +9605,6 @@ with pkgs;
   linkerd_edge = callPackage ../applications/networking/cluster/linkerd/edge.nix { };
   linkerd_stable = linkerd;
 
-  kuma-experimental = callPackage ../applications/networking/cluster/kuma {
-    isFull = true;
-    enableGateway = true;
-    pname = "kuma-experimental";
-  };
   kumactl = callPackage ../applications/networking/cluster/kuma {
     components = [ "kumactl" ];
     pname = "kumactl";
