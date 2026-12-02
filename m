From: "Yifei Sun" <ysun@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] boost193: init at 1.93.0-beta1
Date: Wed, 02 Dec 2026 15:55:49 +0000
Message-ID: <596683.patch.cadddc389a97@nixpkgs.nixlore.dev>
In-Reply-To: <596683@nixpkgs.nixlore.dev>
References: <596683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596683/commits/cadddc389a97671d51e58c6ec6131609d114e079
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/boost/1.93.nix    | 16 ++++++++++++++++
 pkgs/development/libraries/boost/default.nix |  1 +
 pkgs/top-level/all-packages.nix              |  1 +
 3 files changed, 18 insertions(+)
 create mode 100644 pkgs/development/libraries/boost/1.93.nix

diff --git a/pkgs/development/libraries/boost/1.93.nix b/pkgs/development/libraries/boost/1.93.nix
new file mode 100644
index 000000000000..edbdb56f5e25
--- /dev/null
+++ b/pkgs/development/libraries/boost/1.93.nix
@@ -0,0 +1,16 @@
+{
+  callPackage,
+  fetchurl,
+  ...
+}@args:
+
+callPackage ./generic.nix (
+  args
+  // {
+    version = "1.93.0-beta1";
+    src = fetchurl {
+      url = "https://archives.boost.io/beta/1.93.0.beta1/source/boost_1_93_0_b1.tar.bz2";
+      hash = "sha256-0ZURX0iM8aMGcKAFln8oqTNHHwAVHk7vN7Y+CF9gUo0=";
+    };
+  }
+)
diff --git a/pkgs/development/libraries/boost/default.nix b/pkgs/development/libraries/boost/default.nix
index a1125aa67db5..af385818b722 100644
--- a/pkgs/development/libraries/boost/default.nix
+++ b/pkgs/development/libraries/boost/default.nix
@@ -33,4 +33,5 @@ in
   boost190 = makeBoost ./1.90.nix;
   boost191 = makeBoost ./1.91.nix;
   boost192 = makeBoost ./1.92.nix;
+  boost193 = makeBoost ./1.93.nix;
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c62c649d4c9d..3ad3f829a37a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4974,6 +4974,7 @@ with pkgs;
     boost190
     boost191
     boost192
+    boost193
     ;
 
   boost = boost191;
