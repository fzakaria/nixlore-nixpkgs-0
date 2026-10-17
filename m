From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] internetarchive: migrate to by-name
Date: Sat, 17 Oct 2026 11:37:45 +0000
Message-ID: <575218.patch.0be3cd0d42fc@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/0be3cd0d42fc18293efd945c13b9a7b04f999678
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/internetarchive/package.nix | 1 +
 pkgs/top-level/all-packages.nix             | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/in/internetarchive/package.nix

diff --git a/pkgs/by-name/in/internetarchive/package.nix b/pkgs/by-name/in/internetarchive/package.nix
new file mode 100644
index 000000000000..07dba3781be8
--- /dev/null
+++ b/pkgs/by-name/in/internetarchive/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.internetarchive
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5c93342a1b95..e7f68bbb4145 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1979,8 +1979,6 @@ with pkgs;
 
   incus-lts = callPackage ../by-name/in/incus/lts.nix { };
 
-  internetarchive = with python3Packages; toPythonApplication internetarchive;
-
   iocextract = with python3Packages; toPythonApplication iocextract;
 
   iocsearcher = with python3Packages; toPythonApplication iocsearcher;
