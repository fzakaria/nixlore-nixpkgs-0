From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] kuma-dp: migrate to by-name, preserve override behavior
Date: Tue, 07 Apr 2026 14:48:40 +0000
Message-ID: <507629.patch.910f5141a594@nixpkgs.nixlore.dev>
In-Reply-To: <507629@nixpkgs.nixlore.dev>
References: <507629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507629/commits/910f5141a5947e4c71cec6269666ccf57f2f526d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kuma-dp/package.nix | 13 +++++++++++++
 pkgs/top-level/all-packages.nix     |  5 -----
 2 files changed, 13 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/ku/kuma-dp/package.nix

diff --git a/pkgs/by-name/ku/kuma-dp/package.nix b/pkgs/by-name/ku/kuma-dp/package.nix
new file mode 100644
index 000000000000..fc21766a6aff
--- /dev/null
+++ b/pkgs/by-name/ku/kuma-dp/package.nix
@@ -0,0 +1,13 @@
+{
+  kuma,
+  ...
+}@args:
+
+kuma.override (
+  {
+    pname = "kuma-dp";
+    isFull = false;
+    components = [ "kuma-dp" ];
+  }
+  // removeAttrs args [ "kuma" ]
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index df7b4e6de963..ce47db94f8a7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9605,11 +9605,6 @@ with pkgs;
   linkerd_edge = callPackage ../applications/networking/cluster/linkerd/edge.nix { };
   linkerd_stable = linkerd;
 
-  kuma-dp = callPackage ../applications/networking/cluster/kuma {
-    components = [ "kuma-dp" ];
-    pname = "kuma-dp";
-  };
-
   kubernetes-helm = callPackage ../applications/networking/cluster/helm { };
 
   wrapHelm = callPackage ../applications/networking/cluster/helm/wrapper.nix { };
