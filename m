From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] factorio-{,headless,demo,space-age}{,-experimental}: migrate package variants to by-name
Date: Sun, 01 Nov 2026 16:53:06 +0000
Message-ID: <581831.patch.9ce3030be7f9@nixpkgs.nixlore.dev>
In-Reply-To: <581831@nixpkgs.nixlore.dev>
References: <581831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581831/commits/9ce3030be7f9f1f77482cd65277621527b55509b
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fa/factorio-demo-experimental/package.nix | 12 +++++++++
 pkgs/by-name/fa/factorio-demo/package.nix     | 11 ++++++++
 .../fa/factorio-experimental/package.nix      | 12 +++++++++
 .../package.nix                               | 12 +++++++++
 pkgs/by-name/fa/factorio-headless/package.nix | 11 ++++++++
 .../package.nix                               | 12 +++++++++
 .../by-name/fa/factorio-space-age/package.nix | 11 ++++++++
 pkgs/top-level/all-packages.nix               | 26 -------------------
 8 files changed, 81 insertions(+), 26 deletions(-)
 create mode 100644 pkgs/by-name/fa/factorio-demo-experimental/package.nix
 create mode 100644 pkgs/by-name/fa/factorio-demo/package.nix
 create mode 100644 pkgs/by-name/fa/factorio-experimental/package.nix
 create mode 100644 pkgs/by-name/fa/factorio-headless-experimental/package.nix
 create mode 100644 pkgs/by-name/fa/factorio-headless/package.nix
 create mode 100644 pkgs/by-name/fa/factorio-space-age-experimental/package.nix
 create mode 100644 pkgs/by-name/fa/factorio-space-age/package.nix

diff --git a/pkgs/by-name/fa/factorio-demo-experimental/package.nix b/pkgs/by-name/fa/factorio-demo-experimental/package.nix
new file mode 100644
index 000000000000..b3e2ac150a6b
--- /dev/null
+++ b/pkgs/by-name/fa/factorio-demo-experimental/package.nix
@@ -0,0 +1,12 @@
+{
+  factorio,
+  ...
+}@args:
+
+factorio.override (
+  {
+    releaseType = "demo";
+    experimental = true;
+  }
+  // removeAttrs args [ "factorio" ]
+)
diff --git a/pkgs/by-name/fa/factorio-demo/package.nix b/pkgs/by-name/fa/factorio-demo/package.nix
new file mode 100644
index 000000000000..ce4e832d8853
--- /dev/null
+++ b/pkgs/by-name/fa/factorio-demo/package.nix
@@ -0,0 +1,11 @@
+{
+  factorio,
+  ...
+}@args:
+
+factorio.override (
+  {
+    releaseType = "demo";
+  }
+  // removeAttrs args [ "factorio" ]
+)
diff --git a/pkgs/by-name/fa/factorio-experimental/package.nix b/pkgs/by-name/fa/factorio-experimental/package.nix
new file mode 100644
index 000000000000..f642f071ca44
--- /dev/null
+++ b/pkgs/by-name/fa/factorio-experimental/package.nix
@@ -0,0 +1,12 @@
+{
+  factorio,
+  ...
+}@args:
+
+factorio.override (
+  {
+    releaseType = "alpha";
+    experimental = true;
+  }
+  // removeAttrs args [ "factorio" ]
+)
diff --git a/pkgs/by-name/fa/factorio-headless-experimental/package.nix b/pkgs/by-name/fa/factorio-headless-experimental/package.nix
new file mode 100644
index 000000000000..4809ca354720
--- /dev/null
+++ b/pkgs/by-name/fa/factorio-headless-experimental/package.nix
@@ -0,0 +1,12 @@
+{
+  factorio,
+  ...
+}@args:
+
+factorio.override (
+  {
+    releaseType = "headless";
+    experimental = true;
+  }
+  // removeAttrs args [ "factorio" ]
+)
diff --git a/pkgs/by-name/fa/factorio-headless/package.nix b/pkgs/by-name/fa/factorio-headless/package.nix
new file mode 100644
index 000000000000..8f9d0296c0f9
--- /dev/null
+++ b/pkgs/by-name/fa/factorio-headless/package.nix
@@ -0,0 +1,11 @@
+{
+  factorio,
+  ...
+}@args:
+
+factorio.override (
+  {
+    releaseType = "headless";
+  }
+  // removeAttrs args [ "factorio" ]
+)
diff --git a/pkgs/by-name/fa/factorio-space-age-experimental/package.nix b/pkgs/by-name/fa/factorio-space-age-experimental/package.nix
new file mode 100644
index 000000000000..e7a6b29a0065
--- /dev/null
+++ b/pkgs/by-name/fa/factorio-space-age-experimental/package.nix
@@ -0,0 +1,12 @@
+{
+  factorio,
+  ...
+}@args:
+
+factorio.override (
+  {
+    releaseType = "expansion";
+    experimental = true;
+  }
+  // removeAttrs args [ "factorio" ]
+)
diff --git a/pkgs/by-name/fa/factorio-space-age/package.nix b/pkgs/by-name/fa/factorio-space-age/package.nix
new file mode 100644
index 000000000000..909a4eba5af7
--- /dev/null
+++ b/pkgs/by-name/fa/factorio-space-age/package.nix
@@ -0,0 +1,11 @@
+{
+  factorio,
+  ...
+}@args:
+
+factorio.override (
+  {
+    releaseType = "expansion";
+  }
+  // removeAttrs args [ "factorio" ]
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0980a7c08dc5..1ceda7400053 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9338,32 +9338,6 @@ with pkgs;
     d2x-rebirth-full
     ;
 
-  factorio-experimental = factorio.override {
-    releaseType = "alpha";
-    experimental = true;
-  };
-
-  factorio-headless = factorio.override { releaseType = "headless"; };
-
-  factorio-headless-experimental = factorio.override {
-    releaseType = "headless";
-    experimental = true;
-  };
-
-  factorio-demo = factorio.override { releaseType = "demo"; };
-
-  factorio-demo-experimental = factorio.override {
-    releaseType = "demo";
-    experimental = true;
-  };
-
-  factorio-space-age = factorio.override { releaseType = "expansion"; };
-
-  factorio-space-age-experimental = factorio.override {
-    releaseType = "expansion";
-    experimental = true;
-  };
-
   factorio-utils = callPackage ../by-name/fa/factorio/utils.nix { };
 
   freeciv_sdl2 = freeciv.override {
