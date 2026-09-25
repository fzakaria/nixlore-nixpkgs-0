From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] isl_0_28: init at 0.28
Date: Fri, 25 Sep 2026 17:40:02 +0000
Message-ID: <566913.patch.bc515c3c7113@nixpkgs.nixlore.dev>
In-Reply-To: <566913@nixpkgs.nixlore.dev>
References: <566913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566913/commits/bc515c3c71133c9a572d671a56d25eca802d0cbc
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/isl/0.28.0.nix | 11 +++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 13 insertions(+)
 create mode 100644 pkgs/development/libraries/isl/0.28.0.nix

diff --git a/pkgs/development/libraries/isl/0.28.0.nix b/pkgs/development/libraries/isl/0.28.0.nix
new file mode 100644
index 000000000000..56e64c08136f
--- /dev/null
+++ b/pkgs/development/libraries/isl/0.28.0.nix
@@ -0,0 +1,11 @@
+import ./generic.nix rec {
+  version = "0.28";
+  urls = [
+    "mirror://sourceforge/libisl/isl-${version}.tar.xz"
+    "https://libisl.sourceforge.io/isl-${version}.tar.xz"
+  ];
+  sha256 = "sha256-PcMbjhsYMp5C1d+/hN1V4VxZthVpoqskb2FJfZWS9yc=";
+  configureFlags = [
+    "--with-gcc-arch=generic" # don't guess -march=/mtune=
+  ];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b0a6ef09d15a..f87aba5d39a2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2224,11 +2224,13 @@ with pkgs;
       isl_0_20 = callPackage ../development/libraries/isl/0.20.0.nix { };
       isl_0_23 = callPackage ../development/libraries/isl/0.23.0.nix { };
       isl_0_27 = callPackage ../development/libraries/isl/0.27.0.nix { };
+      isl_0_28 = callPackage ../development/libraries/isl/0.28.0.nix { };
     })
     isl
     isl_0_20
     isl_0_23
     isl_0_27
+    isl_0_28
     ;
 
   jamesdsp-pulse = callPackage ../by-name/ja/jamesdsp/package.nix {
