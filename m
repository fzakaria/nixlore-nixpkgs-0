From: "shutdaun" <rostics@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] tcprelay: move to pkgs/by-name, add structuredAttrs
Date: Wed, 06 May 2026 19:36:39 +0000
Message-ID: <517418.patch.7b7bff1415d7@nixpkgs.nixlore.dev>
In-Reply-To: <517418@nixpkgs.nixlore.dev>
References: <517418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517418/commits/7b7bff1415d7aafdd3f1993d386f4c12a88bda0e
X-GitHub-Login: shutdaun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tc/tcprelay/package.nix       | 28 ++++++++++++++++++++++
 pkgs/tools/networking/tcprelay/default.nix | 27 ---------------------
 pkgs/top-level/all-packages.nix            |  2 --
 3 files changed, 28 insertions(+), 29 deletions(-)
 create mode 100644 pkgs/by-name/tc/tcprelay/package.nix
 delete mode 100644 pkgs/tools/networking/tcprelay/default.nix

diff --git a/pkgs/by-name/tc/tcprelay/package.nix b/pkgs/by-name/tc/tcprelay/package.nix
new file mode 100644
index 000000000000..bf5f62094a30
--- /dev/null
+++ b/pkgs/by-name/tc/tcprelay/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitLab,
+}:
+
+buildGoModule rec {
+  pname = "tcprelay";
+  version = "0.1.0";
+
+  src = fetchFromGitLab {
+    owner = "overhead";
+    repo = "tcp-relay";
+    rev = "v${version}";
+    hash = "sha256-CzaZycn6Z9wVIQ2GNX7MN8SJt17ANMmh4meeOl1yKMM=";
+  };
+
+  vendorHash = null;
+  __structuredAttrs = true;
+
+  meta = with lib; {
+    description = "TCP relay written in Go";
+    license = licenses.mit;
+    maintainers = with maintainers; [ shutdaun ];
+    mainProgram = "tcprelay";
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/tools/networking/tcprelay/default.nix b/pkgs/tools/networking/tcprelay/default.nix
deleted file mode 100644
index c5358fb8460f..000000000000
--- a/pkgs/tools/networking/tcprelay/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitLab,
-}:
-
-buildGoModule rec {
-  pname = "tcprelay";
-  version = "0.1.0";
-
-  src = fetchFromGitLab {
-    owner = "overhead";
-    repo = "tcp-relay";
-    rev = "v${version}";
-    hash = "sha256-CzaZycn6Z9wVIQ2GNX7MN8SJt17ANMmh4meeOl1yKMM=";
-  };
-
-  vendorHash = null;
-
-  meta = with lib; {
-    description = "TCP relay written in Go";
-    license = licenses.mit;
-    maintainers = with maintainers; [ shutdaun ];
-    mainProgram = "tcprelay";
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 07cc1eeeeb6b..947fcf6bc63e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3027,8 +3027,6 @@ with pkgs;
 
   namespaced-openvpn = python3Packages.callPackage ../tools/networking/namespaced-openvpn { };
 
-  tcprelay = callPackage ../tools/networking/tcprelay { };
-
   update-dotdee = with python3Packages; toPythonApplication update-dotdee;
 
   update-nix-fetchgit = haskell.lib.compose.justStaticExecutables haskellPackages.update-nix-fetchgit;
