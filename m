From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] i-pi: migrate to by-name
Date: Sat, 17 Oct 2026 11:37:48 +0000
Message-ID: <575218.patch.e71d90baed2f@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/e71d90baed2fcecf3d9610e386d15b05885fbbb7
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/i-/i-pi/package.nix | 1 +
 pkgs/top-level/all-packages.nix  | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/i-/i-pi/package.nix

diff --git a/pkgs/by-name/i-/i-pi/package.nix b/pkgs/by-name/i-/i-pi/package.nix
new file mode 100644
index 000000000000..aa78389e3188
--- /dev/null
+++ b/pkgs/by-name/i-/i-pi/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.i-pi
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 914087c580df..c20e3c4c7a04 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1981,8 +1981,6 @@ with pkgs;
 
   iperf = iperf3;
 
-  i-pi = with python3Packages; toPythonApplication i-pi;
-
   # ipscan is commonly known under the name angryipscanner
   angryipscanner = ipscan;
 
