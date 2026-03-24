From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] calyx-vpn: migrate to by-name
Date: Tue, 24 Mar 2026 14:29:10 +0000
Message-ID: <503064.patch.e5c916e9b769@nixpkgs.nixlore.dev>
In-Reply-To: <503064@nixpkgs.nixlore.dev>
References: <503064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503064/commits/e5c916e9b769473ed6c5e1aae983d21a91efbc49
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/calyx-vpn/package.nix | 7 +++++++
 pkgs/top-level/all-packages.nix       | 4 ----
 2 files changed, 7 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/ca/calyx-vpn/package.nix

diff --git a/pkgs/by-name/ca/calyx-vpn/package.nix b/pkgs/by-name/ca/calyx-vpn/package.nix
new file mode 100644
index 000000000000..579dd98a9cbe
--- /dev/null
+++ b/pkgs/by-name/ca/calyx-vpn/package.nix
@@ -0,0 +1,7 @@
+{
+  riseup-vpn,
+}:
+
+riseup-vpn.override {
+  provider = "calyx";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 758b5f2d0c4c..af2281786caf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2052,10 +2052,6 @@ with pkgs;
 
   bluetooth_battery = python3Packages.callPackage ../applications/misc/bluetooth_battery { };
 
-  calyx-vpn = qt6Packages.callPackage ../tools/networking/bitmask-vpn {
-    provider = "calyx";
-  };
-
   cffconvert = python3Packages.toPythonApplication python3Packages.cffconvert;
 
   clickhouse-lts = callPackage ../by-name/cl/clickhouse/lts.nix { };
