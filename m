From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] cot: migrate to by-name
Date: Sat, 17 Oct 2026 11:37:07 +0000
Message-ID: <575218.patch.dd52cf6abddc@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/dd52cf6abddcbccc6ecff3a6f7876702cdca27ad
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cot/package.nix | 1 +
 pkgs/top-level/all-packages.nix | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/co/cot/package.nix

diff --git a/pkgs/by-name/co/cot/package.nix b/pkgs/by-name/co/cot/package.nix
new file mode 100644
index 000000000000..65ea48c7cf7d
--- /dev/null
+++ b/pkgs/by-name/co/cot/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.cot
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4474deb72c67..e9068c242aca 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1359,8 +1359,6 @@ with pkgs;
 
   cplex = callPackage ../applications/science/math/cplex (config.cplex or { });
 
-  cot = with python3Packages; toPythonApplication cot;
-
   crossplane = with python3Packages; toPythonApplication crossplane;
 
   csv2md = with python3Packages; toPythonApplication csv2md;
