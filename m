From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boost190: init at 1.90.0
Date: Wed, 28 Jan 2026 15:53:20 +0000
Message-ID: <484767.patch.702146a18c3c@nixpkgs.nixlore.dev>
In-Reply-To: <484767@nixpkgs.nixlore.dev>
References: <484767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484767/commits/702146a18c3c45c9449eefb52d2479bf0deec5f3
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/boost/1.90.nix    | 19 +++++++++++++++++++
 pkgs/development/libraries/boost/default.nix |  1 +
 pkgs/top-level/all-packages.nix              |  1 +
 3 files changed, 21 insertions(+)
 create mode 100644 pkgs/development/libraries/boost/1.90.nix

diff --git a/pkgs/development/libraries/boost/1.90.nix b/pkgs/development/libraries/boost/1.90.nix
new file mode 100644
index 000000000000..27069ab5ae0b
--- /dev/null
+++ b/pkgs/development/libraries/boost/1.90.nix
@@ -0,0 +1,19 @@
+{ callPackage, fetchurl, ... }@args:
+
+callPackage ./generic.nix (
+  args
+  // rec {
+    version = "1.90.0";
+
+    src = fetchurl {
+      urls = [
+        "mirror://sourceforge/boost/boost_${builtins.replaceStrings [ "." ] [ "_" ] version}.tar.bz2"
+        "https://boostorg.jfrog.io/artifactory/main/release/${version}/source/boost_${
+          builtins.replaceStrings [ "." ] [ "_" ] version
+        }.tar.bz2"
+      ];
+      # SHA256 from http://www.boost.org/users/history/version_1_90_0.html
+      sha256 = "49551aff3b22cbc5c5a9ed3dbc92f0e23ea50a0f7325b0d198b705e8ee3fc305";
+    };
+  }
+)
diff --git a/pkgs/development/libraries/boost/default.nix b/pkgs/development/libraries/boost/default.nix
index db7a48fc3aa5..87449ec03aa0 100644
--- a/pkgs/development/libraries/boost/default.nix
+++ b/pkgs/development/libraries/boost/default.nix
@@ -31,4 +31,5 @@ in
   boost187 = makeBoost ./1.87.nix;
   boost188 = makeBoost ./1.88.nix;
   boost189 = makeBoost ./1.89.nix;
+  boost190 = makeBoost ./1.90.nix;
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 787beb739e3a..4d72ec1de712 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6513,6 +6513,7 @@ with pkgs;
     boost187
     boost188
     boost189
+    boost190
     ;
 
   boost = boost187;
