From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] virt-top: fix build for gettext 0.25
Date: Sat, 23 Aug 2025 05:50:16 +0000
Message-ID: <436086.patch.81b728b3eb6c@nixpkgs.nixlore.dev>
In-Reply-To: <436086@nixpkgs.nixlore.dev>
References: <436086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436086/commits/81b728b3eb6c9a03663ac98d0dee6df9a86cd6e5
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/virt-top/default.nix  |  4 ++++
 .../virtualization/virt-top/gettext-0.25.patch         | 10 ++++++++++
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/applications/virtualization/virt-top/gettext-0.25.patch

diff --git a/pkgs/applications/virtualization/virt-top/default.nix b/pkgs/applications/virtualization/virt-top/default.nix
index 732aa7d11b08..2a29b0db8b2a 100644
--- a/pkgs/applications/virtualization/virt-top/default.nix
+++ b/pkgs/applications/virtualization/virt-top/default.nix
@@ -19,6 +19,10 @@ stdenv.mkDerivation rec {
     hash = "sha256-C1a47pWtjb38bnwmZ2Zq7/LlW3+BF5BGNMRFi97/ngU=";
   };
 
+  patches = [
+    ./gettext-0.25.patch
+  ];
+
   strictDeps = true;
 
   nativeBuildInputs = [
diff --git a/pkgs/applications/virtualization/virt-top/gettext-0.25.patch b/pkgs/applications/virtualization/virt-top/gettext-0.25.patch
new file mode 100644
index 000000000000..476dbf7d722c
--- /dev/null
+++ b/pkgs/applications/virtualization/virt-top/gettext-0.25.patch
@@ -0,0 +1,10 @@
+--- a/configure.ac.orig	2025-08-23 01:41:53
++++ b/configure.ac	2025-08-23 01:42:14
+@@ -123,6 +123,7 @@
+ 
+ dnl Check for gettext.
+ AM_GNU_GETTEXT([external])
++AM_GNU_GETTEXT_VERSION([0.25])
+ 
+ dnl Write gettext modules for the programs.
+ dnl http://www.le-gall.net/sylvain+violaine/documentation/ocaml-gettext/html/reference-manual/ch03s04.html
