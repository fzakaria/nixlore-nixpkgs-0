From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] fabric: migrate to by-name
Date: Sat, 17 Oct 2026 11:37:32 +0000
Message-ID: <575218.patch.b1f794fce966@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/b1f794fce966e6e6066d85fef101df5f14e5c684
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fabric/package.nix | 1 +
 pkgs/top-level/all-packages.nix    | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/fa/fabric/package.nix

diff --git a/pkgs/by-name/fa/fabric/package.nix b/pkgs/by-name/fa/fabric/package.nix
new file mode 100644
index 000000000000..e35f37346d40
--- /dev/null
+++ b/pkgs/by-name/fa/fabric/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.fabric
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 362229ee56a8..c29441187aa8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1778,8 +1778,6 @@ with pkgs;
 
   expect = tcl8Packages.expect_5;
 
-  fabric = with python3Packages; toPythonApplication fabric;
-
   flatpak-builder = callPackage ../development/tools/flatpak-builder {
     binutils = binutils-unwrapped;
   };
