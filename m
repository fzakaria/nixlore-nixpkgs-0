From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] lvm2_vdo: migrate to by-name
Date: Sun, 22 Nov 2026 21:46:00 +0000
Message-ID: <591869.patch.295a04a876b1@nixpkgs.nixlore.dev>
In-Reply-To: <591869@nixpkgs.nixlore.dev>
References: <591869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591869/commits/295a04a876b15b55796d26adcfed0d9eb1d5a407
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lv/lvm2_vdo/package.nix | 9 +++++++++
 pkgs/top-level/all-packages.nix      | 4 ----
 2 files changed, 9 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/lv/lvm2_vdo/package.nix

diff --git a/pkgs/by-name/lv/lvm2_vdo/package.nix b/pkgs/by-name/lv/lvm2_vdo/package.nix
new file mode 100644
index 000000000000..b05db2be5e1f
--- /dev/null
+++ b/pkgs/by-name/lv/lvm2_vdo/package.nix
@@ -0,0 +1,9 @@
+{
+  lvm2,
+}:
+
+lvm2.override {
+  enableDmeventd = true;
+  enableCmdlib = true;
+  enableVDO = true;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9580080376da..1bb066afc5c3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7215,10 +7215,6 @@ with pkgs;
 
   kmod = callPackage ../os-specific/linux/kmod { };
 
-  lvm2_vdo = lvm2_dmeventd.override {
-    enableVDO = true;
-  };
-
   mdadm = mdadm4;
 
   # minimal-bootstrap packages aren't used for anything but bootstrapping our
