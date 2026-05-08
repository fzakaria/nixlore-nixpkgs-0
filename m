From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] amule-daemon: migrate to by-name
Date: Fri, 08 May 2026 13:54:32 +0000
Message-ID: <518064.patch.d827f6d44190@nixpkgs.nixlore.dev>
In-Reply-To: <518064@nixpkgs.nixlore.dev>
References: <518064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518064/commits/d827f6d44190f3c7197db24d503b06185256469c
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amule-daemon/package.nix | 13 +++++++++++++
 pkgs/top-level/all-packages.nix          |  6 ------
 2 files changed, 13 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/am/amule-daemon/package.nix

diff --git a/pkgs/by-name/am/amule-daemon/package.nix b/pkgs/by-name/am/amule-daemon/package.nix
new file mode 100644
index 000000000000..ba17bbd9921d
--- /dev/null
+++ b/pkgs/by-name/am/amule-daemon/package.nix
@@ -0,0 +1,13 @@
+{
+  amule,
+  ...
+}@args:
+
+amule.override (
+  {
+    monolithic = false;
+    enableDaemon = true;
+    mainProgram = "amuled";
+  }
+  // removeAttrs args [ "amule" ]
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2f9e52e654f5..d48ea19bece9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1446,12 +1446,6 @@ with pkgs;
 
   crystfel-headless = crystfel.override { withGui = false; };
 
-  amule-daemon = amule.override {
-    monolithic = false;
-    enableDaemon = true;
-    mainProgram = "amuled";
-  };
-
   amule-gui = amule.override {
     monolithic = false;
     client = true;
