From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] marimo: migrate to by-name
Date: Sat, 17 Oct 2026 11:37:59 +0000
Message-ID: <575218.patch.fa05972e9a2c@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/fa05972e9a2c21d4734f8efd8cd813ab47b62a3f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/marimo/package.nix | 1 +
 pkgs/top-level/all-packages.nix    | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/ma/marimo/package.nix

diff --git a/pkgs/by-name/ma/marimo/package.nix b/pkgs/by-name/ma/marimo/package.nix
new file mode 100644
index 000000000000..374346d9c075
--- /dev/null
+++ b/pkgs/by-name/ma/marimo/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.marimo
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fdd499850683..786c651749aa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2186,8 +2186,6 @@ with pkgs;
 
   man = man-db;
 
-  marimo = with python3Packages; toPythonApplication marimo;
-
   mcstatus = with python3Packages; toPythonApplication mcstatus;
 
   miniupnpd-nftables = miniupnpd.override { firewall = "nftables"; };
