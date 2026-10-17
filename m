From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] blockdiag: migrate to by-name
Date: Sat, 17 Oct 2026 11:37:01 +0000
Message-ID: <575218.patch.e27e85f0adfe@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/e27e85f0adfeec527aa770ff57bc614d0d2517ac
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blockdiag/package.nix | 1 +
 pkgs/top-level/all-packages.nix       | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/bl/blockdiag/package.nix

diff --git a/pkgs/by-name/bl/blockdiag/package.nix b/pkgs/by-name/bl/blockdiag/package.nix
new file mode 100644
index 000000000000..c40dbcda316d
--- /dev/null
+++ b/pkgs/by-name/bl/blockdiag/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.blockdiag
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5a96c58129b2..f88cd9820a69 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1316,8 +1316,6 @@ with pkgs;
 
   libtorch-bin = callPackage ../development/libraries/science/math/libtorch/bin.nix { };
 
-  blockdiag = with python3Packages; toPythonApplication blockdiag;
-
   bogofilter-sqlite = bogofilter.override { database = sqlite; };
   bogofilter-db = bogofilter.override { database = db; };
 
