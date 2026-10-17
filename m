From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] nixpkgs-pytools: migrate to by-name
Date: Sat, 17 Oct 2026 11:37:20 +0000
Message-ID: <575218.patch.27238943ac1f@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/27238943ac1fb7e1dc046b3fba7c2bb61e525546
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixpkgs-pytools/package.nix | 1 +
 pkgs/top-level/all-packages.nix             | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/ni/nixpkgs-pytools/package.nix

diff --git a/pkgs/by-name/ni/nixpkgs-pytools/package.nix b/pkgs/by-name/ni/nixpkgs-pytools/package.nix
new file mode 100644
index 000000000000..5c3ecda07ae6
--- /dev/null
+++ b/pkgs/by-name/ni/nixpkgs-pytools/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.nixpkgs-pytools
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 070a79086e05..335363bded24 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1498,8 +1498,6 @@ with pkgs;
 
   seaborn-data = callPackage ../tools/misc/seaborn-data { };
 
-  nixpkgs-pytools = with python3.pkgs; toPythonApplication nixpkgs-pytools;
-
   nsz = with python3.pkgs; toPythonApplication nsz;
 
   ocrmypdf = with python3.pkgs; toPythonApplication ocrmypdf;
