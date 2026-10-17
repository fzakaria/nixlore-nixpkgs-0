From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] ghrepo-stats: migrate to by-name
Date: Sat, 17 Oct 2026 11:36:41 +0000
Message-ID: <575218.patch.0cd211a97739@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/0cd211a97739c74b5f111578806c5ddb3af9159f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghrepo-stats/package.nix | 1 +
 pkgs/top-level/all-packages.nix          | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/gh/ghrepo-stats/package.nix

diff --git a/pkgs/by-name/gh/ghrepo-stats/package.nix b/pkgs/by-name/gh/ghrepo-stats/package.nix
new file mode 100644
index 000000000000..5cc49b84db18
--- /dev/null
+++ b/pkgs/by-name/gh/ghrepo-stats/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.ghrepo-stats
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5544f04308f2..7f17f754214b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1029,8 +1029,6 @@ with pkgs;
 
   git-autofixup = perlPackages.GitAutofixup;
 
-  ghrepo-stats = with python3Packages; toPythonApplication ghrepo-stats;
-
   git-filter-repo = with python3Packages; toPythonApplication git-filter-repo;
 
   git-revise = with python3Packages; toPythonApplication git-revise;
