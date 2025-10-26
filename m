From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] phonemizer: use bibtexparser_2
Date: Sun, 26 Oct 2025 03:00:59 +0000
Message-ID: <455704.patch.070a683623d9@nixpkgs.nixlore.dev>
In-Reply-To: <455704@nixpkgs.nixlore.dev>
References: <455704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455704/commits/070a683623d936a067eb9e3e62a9c1144c624316
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's required by clldutils, which segments depends on.
---
 pkgs/by-name/ph/phonemizer/package.nix | 13 +++++++++++++
 pkgs/top-level/all-packages.nix        |  2 --
 2 files changed, 13 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/ph/phonemizer/package.nix

diff --git a/pkgs/by-name/ph/phonemizer/package.nix b/pkgs/by-name/ph/phonemizer/package.nix
new file mode 100644
index 000000000000..1a49b263f00c
--- /dev/null
+++ b/pkgs/by-name/ph/phonemizer/package.nix
@@ -0,0 +1,13 @@
+{
+  python3Packages,
+}:
+
+let
+  pythonPackages = python3Packages.overrideScope (
+    self: super: {
+      bibtexparser = self.bibtexparser_2;
+    }
+  );
+in
+with pythonPackages;
+toPythonApplication phonemizer
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b7f19fb3a1df..911fdc7cdb23 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13038,8 +13038,6 @@ with pkgs;
   cri-o = callPackage ../applications/virtualization/cri-o/wrapper.nix { };
   cri-o-unwrapped = callPackage ../applications/virtualization/cri-o { };
 
-  phonemizer = with python3Packages; toPythonApplication phonemizer;
-
   ### GAMES
 
   inherit (callPackages ../games/fteqw { })
