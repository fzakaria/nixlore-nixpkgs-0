From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] ocrmypdf: migrate to by-name
Date: Sat, 17 Oct 2026 11:37:22 +0000
Message-ID: <575218.patch.17f8472efef5@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/17f8472efef59ab4c7704234b92aa735e897e357
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/ocrmypdf/package.nix | 1 +
 pkgs/top-level/all-packages.nix      | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/oc/ocrmypdf/package.nix

diff --git a/pkgs/by-name/oc/ocrmypdf/package.nix b/pkgs/by-name/oc/ocrmypdf/package.nix
new file mode 100644
index 000000000000..d4b6162dbdad
--- /dev/null
+++ b/pkgs/by-name/oc/ocrmypdf/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.ocrmypdf
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8762d8739b9c..e103b2f01dc9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1498,8 +1498,6 @@ with pkgs;
 
   seaborn-data = callPackage ../tools/misc/seaborn-data { };
 
-  ocrmypdf = with python3.pkgs; toPythonApplication ocrmypdf;
-
   online-judge-tools = with python3.pkgs; toPythonApplication online-judge-tools;
 
   inherit (ocamlPackages) patdiff;
