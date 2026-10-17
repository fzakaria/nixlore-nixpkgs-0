From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] git-filter-repo: migrate to by-name
Date: Sat, 17 Oct 2026 11:36:42 +0000
Message-ID: <575218.patch.0a72261dd211@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/0a72261dd2113071aca7ad10f018094655234a0f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-filter-repo/package.nix | 1 +
 pkgs/top-level/all-packages.nix             | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/gi/git-filter-repo/package.nix

diff --git a/pkgs/by-name/gi/git-filter-repo/package.nix b/pkgs/by-name/gi/git-filter-repo/package.nix
new file mode 100644
index 000000000000..07bad62fc022
--- /dev/null
+++ b/pkgs/by-name/gi/git-filter-repo/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.git-filter-repo
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7f17f754214b..0ada0ddc86d0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1029,8 +1029,6 @@ with pkgs;
 
   git-autofixup = perlPackages.GitAutofixup;
 
-  git-filter-repo = with python3Packages; toPythonApplication git-filter-repo;
-
   git-revise = with python3Packages; toPythonApplication git-revise;
 
   ### APPLICATIONS/EMULATORS
