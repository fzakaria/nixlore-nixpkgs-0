From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] git-revise: migrate to by-name
Date: Sat, 17 Oct 2026 11:36:43 +0000
Message-ID: <575218.patch.22f7ed663a66@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/22f7ed663a66feef14df93a999b44f9122c53173
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-revise/package.nix | 1 +
 pkgs/top-level/all-packages.nix        | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/gi/git-revise/package.nix

diff --git a/pkgs/by-name/gi/git-revise/package.nix b/pkgs/by-name/gi/git-revise/package.nix
new file mode 100644
index 000000000000..472221112d17
--- /dev/null
+++ b/pkgs/by-name/gi/git-revise/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.git-revise
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0ada0ddc86d0..67eba0d64fc7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1029,8 +1029,6 @@ with pkgs;
 
   git-autofixup = perlPackages.GitAutofixup;
 
-  git-revise = with python3Packages; toPythonApplication git-revise;
-
   ### APPLICATIONS/EMULATORS
 
   _86box-with-roms = _86box.override {
