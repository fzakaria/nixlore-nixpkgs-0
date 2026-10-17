From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] indexed-bzip2: migrate to by-name
Date: Sat, 17 Oct 2026 11:37:44 +0000
Message-ID: <575218.patch.e719cf75c485@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/e719cf75c48588b6bfe614301af5b6448a6ed6a8
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/indexed-bzip2/package.nix | 1 +
 pkgs/top-level/all-packages.nix           | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/in/indexed-bzip2/package.nix

diff --git a/pkgs/by-name/in/indexed-bzip2/package.nix b/pkgs/by-name/in/indexed-bzip2/package.nix
new file mode 100644
index 000000000000..c256c03b8ab5
--- /dev/null
+++ b/pkgs/by-name/in/indexed-bzip2/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.indexed-bzip2
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ec1818ad95da..5c93342a1b95 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1979,8 +1979,6 @@ with pkgs;
 
   incus-lts = callPackage ../by-name/in/incus/lts.nix { };
 
-  indexed-bzip2 = with python3Packages; toPythonApplication indexed-bzip2;
-
   internetarchive = with python3Packages; toPythonApplication internetarchive;
 
   iocextract = with python3Packages; toPythonApplication iocextract;
