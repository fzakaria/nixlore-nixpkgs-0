From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] latex2mathml: migrate to by-name
Date: Sat, 17 Oct 2026 11:37:13 +0000
Message-ID: <575218.patch.bd6b0cd3a261@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/bd6b0cd3a261c87b4e9e00297636e538d09544ab
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/latex2mathml/package.nix | 1 +
 pkgs/top-level/all-packages.nix          | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/la/latex2mathml/package.nix

diff --git a/pkgs/by-name/la/latex2mathml/package.nix b/pkgs/by-name/la/latex2mathml/package.nix
new file mode 100644
index 000000000000..6e2cfef5ce40
--- /dev/null
+++ b/pkgs/by-name/la/latex2mathml/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.latex2mathml
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 622dd225ae20..b45454803576 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1405,8 +1405,6 @@ with pkgs;
 
   dblatexFull = dblatex.override { enableAllFeatures = true; };
 
-  latex2mathml = with python3Packages; toPythonApplication latex2mathml;
-
   pgf = pgf2;
 
   texFunctions = callPackage ../tools/typesetting/tex/nix pkgs;
