From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sageWithDoc: move override to by-name to improve eval
Date: Mon, 04 Aug 2025 14:54:43 +0000
Message-ID: <430958.patch.4fec1d4e9a79@nixpkgs.nixlore.dev>
In-Reply-To: <430958@nixpkgs.nixlore.dev>
References: <430958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430958/commits/4fec1d4e9a792241ff0d986091f0c37c99c1dc54
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sageWithDoc/package.nix | 7 +++++++
 pkgs/top-level/all-packages.nix         | 2 --
 2 files changed, 7 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/sa/sageWithDoc/package.nix

diff --git a/pkgs/by-name/sa/sageWithDoc/package.nix b/pkgs/by-name/sa/sageWithDoc/package.nix
new file mode 100644
index 000000000000..8fdde2f50f84
--- /dev/null
+++ b/pkgs/by-name/sa/sageWithDoc/package.nix
@@ -0,0 +1,7 @@
+{
+  sage,
+}:
+
+sage.override {
+  withDoc = true;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ab76551da97f..5a65719b185e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15174,8 +15174,6 @@ with pkgs;
 
   p4est-dbg = p4est.override { debug = true; };
 
-  sageWithDoc = sage.override { withDoc = true; };
-
   suitesparse_5_3 = callPackage ../development/libraries/science/math/suitesparse {
     inherit (llvmPackages) openmp;
   };
