From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] csv2md: migrate to by-name
Date: Sat, 17 Oct 2026 11:37:09 +0000
Message-ID: <575218.patch.e70c8c1937e5@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/e70c8c1937e52c78ce50d1ad2a5a87bbb951a669
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cs/csv2md/package.nix | 1 +
 pkgs/top-level/all-packages.nix    | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/cs/csv2md/package.nix

diff --git a/pkgs/by-name/cs/csv2md/package.nix b/pkgs/by-name/cs/csv2md/package.nix
new file mode 100644
index 000000000000..3e9246c6afaa
--- /dev/null
+++ b/pkgs/by-name/cs/csv2md/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.csv2md
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b83607297b38..f8300fc0dbac 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1359,8 +1359,6 @@ with pkgs;
 
   cplex = callPackage ../applications/science/math/cplex (config.cplex or { });
 
-  csv2md = with python3Packages; toPythonApplication csv2md;
-
   dataclass-wizard = with python3Packages; toPythonApplication dataclass-wizard;
 
   datasette = with python3Packages; toPythonApplication datasette;
