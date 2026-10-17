From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] gvm-tools: migrate to by-name
Date: Sat, 17 Oct 2026 11:37:39 +0000
Message-ID: <575218.patch.a724947af8e1@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/a724947af8e143d02ba7bc5e4051c3c4963035a6
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gv/gvm-tools/package.nix | 1 +
 pkgs/top-level/all-packages.nix       | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/gv/gvm-tools/package.nix

diff --git a/pkgs/by-name/gv/gvm-tools/package.nix b/pkgs/by-name/gv/gvm-tools/package.nix
new file mode 100644
index 000000000000..27af92540aa8
--- /dev/null
+++ b/pkgs/by-name/gv/gvm-tools/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.gvm-tools
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1377020ecd8e..24513df7994a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1921,8 +1921,6 @@ with pkgs;
     withXorg = false;
   };
 
-  gvm-tools = with python3.pkgs; toPythonApplication gvm-tools;
-
   haskell-language-server =
     callPackage ../development/tools/haskell/haskell-language-server/withWrapper.nix
       { };
