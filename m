From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] github-to-sqlite: migrate to by-name
Date: Sat, 17 Oct 2026 11:36:55 +0000
Message-ID: <575218.patch.37611ee1250e@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/37611ee1250e8c217c88510367dcf9063dd78689
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/github-to-sqlite/package.nix | 1 +
 pkgs/top-level/all-packages.nix              | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/gi/github-to-sqlite/package.nix

diff --git a/pkgs/by-name/gi/github-to-sqlite/package.nix b/pkgs/by-name/gi/github-to-sqlite/package.nix
new file mode 100644
index 000000000000..b99d8ce94ada
--- /dev/null
+++ b/pkgs/by-name/gi/github-to-sqlite/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.github-to-sqlite
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b364ab3ecb3a..db1bbea4c3eb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1248,8 +1248,6 @@ with pkgs;
 
   gancioPlugins = recurseIntoAttrs (callPackage ../by-name/ga/gancio/plugins.nix { });
 
-  github-to-sqlite = with python3Packages; toPythonApplication github-to-sqlite;
-
   glm_1_0_1 = callPackage ../by-name/gl/glm/1_0_1.nix { };
 
   go2tv-lite = go2tv.override { withGui = false; };
