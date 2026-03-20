From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] djgpp_i686: migrate lowPrio wrapper to by-name to reduce merge conflicts
Date: Fri, 20 Mar 2026 23:32:51 +0000
Message-ID: <501790.patch.d5c4368a8549@nixpkgs.nixlore.dev>
In-Reply-To: <501790@nixpkgs.nixlore.dev>
References: <501790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501790/commits/d5c4368a85491b2586dac8ce7c7d7847f5c56a1d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dj/djgpp_i686/package.nix | 10 ++++++++++
 pkgs/top-level/all-packages.nix        |  6 ------
 2 files changed, 10 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/dj/djgpp_i686/package.nix

diff --git a/pkgs/by-name/dj/djgpp_i686/package.nix b/pkgs/by-name/dj/djgpp_i686/package.nix
new file mode 100644
index 000000000000..06478cc7a8a8
--- /dev/null
+++ b/pkgs/by-name/dj/djgpp_i686/package.nix
@@ -0,0 +1,10 @@
+{
+  lib,
+  djgpp_i586,
+}:
+
+lib.lowPrio (
+  djgpp_i586.override {
+    targetArchitecture = "i686";
+  }
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 60f96ea75f5b..1b3377fdfc23 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -335,12 +335,6 @@ with pkgs;
   dinghy = with python3Packages; toPythonApplication dinghy;
 
   djgpp = djgpp_i586;
-  djgpp_i686 = lowPrio (
-    callPackage ../development/compilers/djgpp {
-      targetArchitecture = "i686";
-      stdenv = gcc14Stdenv;
-    }
-  );
 
   dnf-plugins-core = with python3Packages; toPythonApplication dnf-plugins-core;
 
