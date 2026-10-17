From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] bump2version: migrate to by-name
Date: Sat, 17 Oct 2026 11:36:38 +0000
Message-ID: <575218.patch.b13314f6ff0b@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/b13314f6ff0b712fee92b6131407c2d0a281f24b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bump2version/package.nix | 1 +
 pkgs/top-level/all-packages.nix          | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/bu/bump2version/package.nix

diff --git a/pkgs/by-name/bu/bump2version/package.nix b/pkgs/by-name/bu/bump2version/package.nix
new file mode 100644
index 000000000000..034ffdc98d05
--- /dev/null
+++ b/pkgs/by-name/bu/bump2version/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.bump2version
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f9cc4aea0749..79b316c8b167 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -999,8 +999,6 @@ with pkgs;
 
   winbox = winbox4;
 
-  bump2version = with python3Packages; toPythonApplication bump2version;
-
   datalad = with python3Packages; toPythonApplication datalad;
 
   datalad-gooey = with python3Packages; toPythonApplication datalad-gooey;
