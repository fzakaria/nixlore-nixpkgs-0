From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] lvm2_dmeventd: migrate wrapper to by-name
Date: Sun, 22 Nov 2026 21:45:59 +0000
Message-ID: <591869.patch.f5784f628691@nixpkgs.nixlore.dev>
In-Reply-To: <591869@nixpkgs.nixlore.dev>
References: <591869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591869/commits/f5784f628691f829aa82ba6ce101a19196c01fa9
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lv/lvm2_dmeventd/package.nix | 8 ++++++++
 pkgs/top-level/all-packages.nix           | 4 ----
 2 files changed, 8 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/lv/lvm2_dmeventd/package.nix

diff --git a/pkgs/by-name/lv/lvm2_dmeventd/package.nix b/pkgs/by-name/lv/lvm2_dmeventd/package.nix
new file mode 100644
index 000000000000..6c61b50298d0
--- /dev/null
+++ b/pkgs/by-name/lv/lvm2_dmeventd/package.nix
@@ -0,0 +1,8 @@
+{
+  lvm2,
+}:
+
+lvm2.override {
+  enableDmeventd = true;
+  enableCmdlib = true;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7f1fea4525b0..9580080376da 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7215,10 +7215,6 @@ with pkgs;
 
   kmod = callPackage ../os-specific/linux/kmod { };
 
-  lvm2_dmeventd = lvm2.override {
-    enableDmeventd = true;
-    enableCmdlib = true;
-  };
   lvm2_vdo = lvm2_dmeventd.override {
     enableVDO = true;
   };
