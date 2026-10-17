From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] liquidctl: migrate to by-name
Date: Sat, 17 Oct 2026 11:37:58 +0000
Message-ID: <575218.patch.0cdff1b594a0@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/0cdff1b594a06828141692ee9a8072608d739d3f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liquidctl/package.nix | 1 +
 pkgs/top-level/all-packages.nix       | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/li/liquidctl/package.nix

diff --git a/pkgs/by-name/li/liquidctl/package.nix b/pkgs/by-name/li/liquidctl/package.nix
new file mode 100644
index 000000000000..cb8bba12fd68
--- /dev/null
+++ b/pkgs/by-name/li/liquidctl/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.liquidctl
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f204815bcecb..fdd499850683 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2182,8 +2182,6 @@ with pkgs;
 
   linux-gpib = callPackage ../applications/science/electronics/linux-gpib/user.nix { };
 
-  liquidctl = with python3Packages; toPythonApplication liquidctl;
-
   madlang = haskell.lib.compose.justStaticExecutables haskellPackages.madlang;
 
   man = man-db;
