From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] behave: migrate to by-name
Date: Sat, 17 Oct 2026 11:37:00 +0000
Message-ID: <575218.patch.73ebfc8d4ca2@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/73ebfc8d4ca218110380c479760ca97dd85f1be2
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/behave/package.nix | 1 +
 pkgs/top-level/all-packages.nix    | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/be/behave/package.nix

diff --git a/pkgs/by-name/be/behave/package.nix b/pkgs/by-name/be/behave/package.nix
new file mode 100644
index 000000000000..d714b1a05a31
--- /dev/null
+++ b/pkgs/by-name/be/behave/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.behave
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 27973ed9a640..5a96c58129b2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1316,8 +1316,6 @@ with pkgs;
 
   libtorch-bin = callPackage ../development/libraries/science/math/libtorch/bin.nix { };
 
-  behave = with python3Packages; toPythonApplication behave;
-
   blockdiag = with python3Packages; toPythonApplication blockdiag;
 
   bogofilter-sqlite = bogofilter.override { database = sqlite; };
