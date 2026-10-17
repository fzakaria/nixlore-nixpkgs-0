From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] executor: migrate to by-name
Date: Sat, 17 Oct 2026 11:37:31 +0000
Message-ID: <575218.patch.2fcb0bda87b6@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/2fcb0bda87b62eb85a41cafcbbd3d739f0a4b109
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/executor/package.nix | 1 +
 pkgs/top-level/all-packages.nix      | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/ex/executor/package.nix

diff --git a/pkgs/by-name/ex/executor/package.nix b/pkgs/by-name/ex/executor/package.nix
new file mode 100644
index 000000000000..56c572f632bc
--- /dev/null
+++ b/pkgs/by-name/ex/executor/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.executor
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3bf301ad88a5..362229ee56a8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1774,8 +1774,6 @@ with pkgs;
 
   emborg = python3Packages.callPackage ../development/python-modules/emborg { };
 
-  executor = with python3Packages; toPythonApplication executor;
-
   exiftool = perlPackages.ImageExifTool;
 
   expect = tcl8Packages.expect_5;
