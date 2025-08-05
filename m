From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kid3-{cli-kde-qt}: move to by-name to reduce evaluation overhead
Date: Tue, 05 Aug 2025 14:48:35 +0000
Message-ID: <431190.patch.9afb2f32447b@nixpkgs.nixlore.dev>
In-Reply-To: <431190@nixpkgs.nixlore.dev>
References: <431190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431190/commits/9afb2f32447b14a3d462a58a90899b7effa4d064
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kid3-cli/package.nix |  9 +++++++++
 pkgs/by-name/ki/kid3-kde/package.nix |  9 +++++++++
 pkgs/by-name/ki/kid3-qt/package.nix  |  9 +++++++++
 pkgs/top-level/all-packages.nix      | 16 ----------------
 4 files changed, 27 insertions(+), 16 deletions(-)
 create mode 100644 pkgs/by-name/ki/kid3-cli/package.nix
 create mode 100644 pkgs/by-name/ki/kid3-kde/package.nix
 create mode 100644 pkgs/by-name/ki/kid3-qt/package.nix

diff --git a/pkgs/by-name/ki/kid3-cli/package.nix b/pkgs/by-name/ki/kid3-cli/package.nix
new file mode 100644
index 000000000000..6232271b9e33
--- /dev/null
+++ b/pkgs/by-name/ki/kid3-cli/package.nix
@@ -0,0 +1,9 @@
+{
+  kid3,
+}:
+
+kid3.override {
+  withCLI = true;
+  withKDE = false;
+  withQt = false;
+}
diff --git a/pkgs/by-name/ki/kid3-kde/package.nix b/pkgs/by-name/ki/kid3-kde/package.nix
new file mode 100644
index 000000000000..678278d251d2
--- /dev/null
+++ b/pkgs/by-name/ki/kid3-kde/package.nix
@@ -0,0 +1,9 @@
+{
+  kid3,
+}:
+
+kid3.override {
+  withCLI = true;
+  withKDE = true;
+  withQt = false;
+}
diff --git a/pkgs/by-name/ki/kid3-qt/package.nix b/pkgs/by-name/ki/kid3-qt/package.nix
new file mode 100644
index 000000000000..b4241152c1ed
--- /dev/null
+++ b/pkgs/by-name/ki/kid3-qt/package.nix
@@ -0,0 +1,9 @@
+{
+  kid3,
+}:
+
+kid3.override {
+  withCLI = true;
+  withKDE = false;
+  withQt = true;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f64bfcdaa731..2a5ae385d8c8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12603,22 +12603,6 @@ with pkgs;
 
   kexi = libsForQt5.callPackage ../applications/office/kexi { };
 
-  kid3-cli = kid3.override {
-    withCLI = true;
-    withKDE = false;
-    withQt = false;
-  };
-  kid3-kde = kid3.override {
-    withCLI = true;
-    withKDE = true;
-    withQt = false;
-  };
-  kid3-qt = kid3.override {
-    withCLI = true;
-    withKDE = false;
-    withQt = true;
-  };
-
   kiwix = libsForQt5.callPackage ../applications/misc/kiwix { };
 
   kiwix-tools = callPackage ../applications/misc/kiwix/tools.nix { };
