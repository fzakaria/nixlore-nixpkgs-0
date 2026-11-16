From: "Leona Maroni" <lm@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] percona-server_9_7: init at 9.7.2-3
Date: Mon, 16 Nov 2026 09:17:58 +0000
Message-ID: <588938.patch.909650687f2c@nixpkgs.nixlore.dev>
In-Reply-To: <588938@nixpkgs.nixlore.dev>
References: <588938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588938/commits/909650687f2cdea17d0122e90e4cd7b655ac1ef3
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/mysql/common.nix                | 1 +
 pkgs/servers/sql/percona-server/common.nix  | 3 +++
 pkgs/servers/sql/percona-server/default.nix | 4 ++++
 pkgs/top-level/all-packages.nix             | 1 +
 4 files changed, 9 insertions(+)

diff --git a/nixos/tests/mysql/common.nix b/nixos/tests/mysql/common.nix
index 37500edc61d8..7102b20d9602 100644
--- a/nixos/tests/mysql/common.nix
+++ b/nixos/tests/mysql/common.nix
@@ -8,6 +8,7 @@
   };
   perconaPackages = {
     inherit (pkgs) percona-server_8_4;
+    inherit (pkgs) percona-server_9_7;
   };
   mkTestName =
     pkg:
diff --git a/pkgs/servers/sql/percona-server/common.nix b/pkgs/servers/sql/percona-server/common.nix
index 9cbc4023da26..265324371e57 100644
--- a/pkgs/servers/sql/percona-server/common.nix
+++ b/pkgs/servers/sql/percona-server/common.nix
@@ -56,6 +56,9 @@ let
   common = finalAttrs: {
     inherit version;
 
+    __structuredAttrs = true;
+    strictDeps = true;
+
     src = fetchurl {
       url = "https://downloads.percona.com/downloads/Percona-Server-${lib.versions.majorMinor finalAttrs.version}/Percona-Server-${finalAttrs.version}/source/tarball/percona-server-${finalAttrs.version}.tar.gz";
       inherit hash;
diff --git a/pkgs/servers/sql/percona-server/default.nix b/pkgs/servers/sql/percona-server/default.nix
index 1135e5f08389..80e227646021 100644
--- a/pkgs/servers/sql/percona-server/default.nix
+++ b/pkgs/servers/sql/percona-server/default.nix
@@ -3,5 +3,9 @@ self: {
     version = "8.4.11-11";
     hash = "sha256-L7kOI1wlGD1zyXLLpIGjLqLZDO/KBmn+B4be/CrN+hg=";
   };
+  percona-server_9_7 = self.callPackage ./common.nix { } {
+    version = "9.7.2-3";
+    hash = "sha256-343unNz7tXxlquhk5oeK7EO/hBwotcH7pgoSI3NRoFM=";
+  };
   percona-server = self.percona-server_8_4;
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a47584d91010..17b4373e55ad 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2451,6 +2451,7 @@ with pkgs;
   patchutils_0_4_2 = callPackage ../tools/text/patchutils/0.4.2.nix { };
 
   inherit (import ../servers/sql/percona-server pkgs)
+    percona-server_9_7
     percona-server_8_4
     percona-server
     ;
