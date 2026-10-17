From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] ropgadget: migrate to by-name
Date: Sat, 17 Oct 2026 11:37:26 +0000
Message-ID: <575218.patch.c5cc9141afde@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/c5cc9141afde5717f8e65db1af884b010bfaa6b1
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/ropgadget/package.nix | 1 +
 pkgs/top-level/all-packages.nix       | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/ro/ropgadget/package.nix

diff --git a/pkgs/by-name/ro/ropgadget/package.nix b/pkgs/by-name/ro/ropgadget/package.nix
new file mode 100644
index 000000000000..23aa29c4b154
--- /dev/null
+++ b/pkgs/by-name/ro/ropgadget/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.ropgadget
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 55f43b6e78a6..acf5cf6578ea 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1500,8 +1500,6 @@ with pkgs;
 
   inherit (ocamlPackages) patdiff;
 
-  ropgadget = with python3Packages; toPythonApplication ropgadget;
-
   scour = with python3Packages; toPythonApplication scour;
 
   steampipePackages = recurseIntoAttrs (callPackage ../tools/misc/steampipe-packages { });
